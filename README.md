# iText DITO Editor Server 2.0.5 (Docker ARM64 / AMD64)

Docker setup สำหรับรัน **iText DITO Editor Server 2.0.5** แบบ Native บน Apple Silicon (ARM64) และ AMD64 ด้วย `bellsoft/liberica-openjre-alpine:17.0.19`

> **หมายเหตุด้านความปลอดภัย (Local Lab Only):**
> `editor-server-2.0.5.jar` เป็นเวอร์ชันปี 2021 ที่มี dependency ภายในติด CVE สำคัญหลายรายการ (เช่น `commons-text 1.8` CVE-2022-42889, `snakeyaml 1.26` CVE-2022-1471, `batik 1.12`, `xalan 2.7.2`, `jetty 9.4` EOL)
> โปรเจ็คนี้จัดทำเพื่อใช้ **เรียนรู้และทดสอบบนเครื่อง Local เท่านั้น** โดยผูกพอร์ตไว้เฉพาะ `127.0.0.1` ห้าม expose สู่ Internet หรือใช้งาน Production โดยไม่อัปเกรดเป็นเวอร์ชันล่าสุดจาก iText Customer Portal

## การเตรียมไฟล์ก่อนใช้งาน

ไฟล์ binary เชิงพาณิชย์ไม่ได้ถูกเก็บไว้ใน Git (`*.jar` อยู่ใน `.gitignore`) ให้เตรียมไฟล์ดังนี้:

1. วางไฟล์ `editor-server-2.0.5.jar` ที่ดาวน์โหลดจาก iText ไว้ที่ root ของโปรเจ็คนี้
2. สร้างโฟลเดอร์ `work/` และ `log/` (Docker Compose จะสร้างให้อัตโนมัติหากยังไม่มี)

## วิธีรันด้วย Docker Compose

```bash
# Build และรันในโหมด background
docker compose up -d --build

# ดู log แบบเรียลไทม์
docker compose logs -f

# ตรวจสอบสถานะ Healthcheck
curl -s http://127.0.0.1:9081/healthcheck

# หยุดการทำงาน
docker compose down
```

### สำหรับผู้ใช้ Podman บน Linux ที่มี SELinux

```bash
podman compose -f docker-compose.yml -f docker-compose.podman.yml up -d --build
```

## Endpoints

| Service | URL | คำอธิบาย |
|---|---|---|
| Editor UI & API | `http://127.0.0.1:9080` | หน้าจอออกแบบ Template `.dito` |
| Admin / Healthcheck | `http://127.0.0.1:9081/healthcheck` | Dropwizard Admin & Healthcheck |

## การสแกนช่องโหว่ (Optional สำหรับบทเรียน DevSecOps)

```bash
# ตรวจ secret ใน Git
gitleaks detect --source . --redact -v

# สแกน Docker image หลัง build (ต้องติดตั้ง trivy)
trivy image docker.io/jaturon2526/itext-dito-editor-mac-arm64:2.0.5
```
