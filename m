Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796999120;
	b=Qrn0hfKcuMrqNgyJX9AtEdUf0NzkLXnejgm38k9MCLBw8TprqPt6VVys3GiQSpSiCKGJ
	 j6CjZDs8AEZJgpd/2CTIz/HbS5Qz6ftaRpiMkdmIG7CfEJ97/ui8yJ7F+4JnX6zBUa+GW
	 +KjedaqNiaj4ET3EMHS1NhICKOhOhx49Oy26VytdhxnSRfAMfz/S4EzYggFvpZCW3ghiK
	 Zx2loQj8f1Blr1E5fThPIfajJUqChSV5eutzSc0YyKac+AJXTpAgfckf5sGtT0uFVwAzx
	 yrsUTnDkk7NAVkl6GCHOoSwDu1g0R6BVw/xkuy38B62xqv9+rFqH6ekTQ1Y7kO3QNZg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796999120;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=xKuCveXrwjaRWCJ18K9wiBtracEx1Sp6JQupwqKAPP0=;
	b=40xb2KJ5sqiStjWPme2bqclQldrbTch/ENlfzpiIL66g0cfPyThNKiL5f3cUNIM/aUZq
	 36p2D27PFnhxmc4FkH3MboNWMvaoYj1JRhtMk/kQtrpMRNt7yeBT4ueLsPo9Z21qjZrgZ
	 GCy8eyxKRY7uFCzdJ1EjIdQRsFdrQUMDjaMof7fnN7qz2MeUxk7gk8f7zbQh1wkpFfqMi
	 IMCz1yX5uQAI4San+SkbA6YuycyCJOwGYt1bRObziIF5D++qArOhu5SVzp9igINzoEHes
	 7QeUXjuPTvH5UUkC2QXGf6eqxJeg+HiPfnvtyGt8fljDUXsOSql4D4YbS98r+dG52Jw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=stellman-greene.com;
	spf=none smtp.mailfrom=stellman-greene.com;
	dkim=pass header.d=stellman-greene-com.20260707.gappssmtp.com header.i=@stellman-greene-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=PGtQhg0q;
	arc=none smtp.remote-ip=209.85.219.47
Received: from mail-qv1-f47.google.com (mail-qv1-f47.google.com [209.85.219.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0926D606A32E
	for <virtualization@lists.linux.dev>; Fri, 11 Dec 2026 14:25:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0926D606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=stellman-greene.com
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=stellman-greene.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=stellman-greene-com.20260707.gappssmtp.com header.i=@stellman-greene-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=PGtQhg0q
Received: by mail-qv1-f47.google.com with SMTP id 6a1803df08f44-921365696d9so6826036d6.1
        for <virtualization@lists.linux.dev>; Fri, 11 Dec 2026 06:25:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=stellman-greene-com.20260707.gappssmtp.com; s=20260707; t=1796999118; x=1797603918; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=xKuCveXrwjaRWCJ18K9wiBtracEx1Sp6JQupwqKAPP0=;
        b=PGtQhg0qmuED/8XjsNmyl0yaUK1f1//iBEcSgUI6iLx8/PEKz+jqruOvwFPa2nqH8f
         qDwbK2LjmKeHXuMezS98jb/LosOGXWk340K+UfLwPdLaJNNXqfgdENm5ECbC+lQsvVSW
         0VgfEH1CihrPCJDNqoyhqHA3gn1GJlFvIdp34OWTlTddHdFUXo2M2t9HUNliEcvNIxuC
         cnkhL+wy5F7FFvpa62A2S1jIYQ6mYymT3pr2uEHtzpeTC+v6pWQXXxhpeXFPAokRDtd8
         KzjbNulTCzUwrFak3ZcDX+seG5Mp32UtwpQdHcMLdaSpUk3lcbmg2nVBt3mqoZ1YCQzG
         /icg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796999118; x=1797603918;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xKuCveXrwjaRWCJ18K9wiBtracEx1Sp6JQupwqKAPP0=;
        b=M83Mjdd571ilwATuEfqI9kWWtxnN1oYcA76BO0vwChlzrJAIZDI9isdlI/9OlvyhTE
         Ii8Wfg42UIMvQResp2eUzX1WJTF3JVhoahqYWhdqVHfcpYAzZf1X1us4BstluULXlDFZ
         ICQVTEBciHc0yJe4AIPaQTJYvx839zv/xXi1V6guS/x9yvb4EoGmVj3rdCyjlaTrWalc
         4LyWTLL8dTz7Apd+reyYrTQh9FtsHuIbfCuoaUm2nBlfCcQtr0QMszFUbO2jK8b4bPu8
         LayF2XBaandr8pUOAOfWOytUQOf4UH25ar/qyshLe6IB71U5u4UzzOZZYanMiqOk16ik
         FUmA==
X-Forwarded-Encrypted: i=1; AL+hErErA7QdphIAe5+xgSVvKpridq5EGdMFPxBGthMp91XQ8xOd5m1yaTOJ1w+wC879msyJAJtJgCI8zYUuwFVQrg==@lists.linux.dev
X-Gm-Message-State: APuU4Z9FyV2v+wIjGCH7Usi0iQhnjEPSen++/AxsMvoQSkQ8htIfB+dS
	nmoL+liPyQN07wTrhv97oQHnbtdYA19CBRUnmwvVIrYLSNfmqNK+KboPHpmEK34FQI8=
X-Gm-Gg: AZFdTZdQhlaKAECuOotvHRxlj2Glb3fShri5VMwF0n0VRhmuT0RkokgT60up4bWnxKB
	r0XL9FqHB/lYh6B28L4Z9CjDD5EulwMC7qWddGqjzRs9UysCn9bSibTupmOEqKHd4w8mRlnQVNV
	ePHt7D43TypFxqDHb9Ijuwe74WZ3QorQ3rLQvXZpS4pwH3B0woegbMJ3dMRiIZY03kwZtIWd695
	8zJ08qGFRgyN6ebwoTSqhcDsCHQ+DjgzwUK/xRXSeZhH0iu1kAx9O4JMR5NGLrDcDK6nEQMkf5K
	5ctvXx/jMj51QflJlRUTGMqAyAcYNgCoFFYxiSSY9tEzKNbR81mBRYosLYAxUGtSrNJPMy7LY2N
	YDg8J8ARmb9gUso6O6J2XL40xNQ29XINVyWDqOJBMbLUzwxFITyNbOKlLvQ5LtgJiIDCv3O0Zrk
	T4Thzi0L9lOFuhAEjElVhdf7860Sa35BGCikCLI7/+frl0CgQsD1WnVharIcvFDEtrSOyqePvNx
	NQwjICPeVx34SW7P7L5kNm1wh0/YDHUwnSE5Noj1tPBHHIhnFA6MWrrMYy7hbKhXJs9yjGNLXUh
	0EtJyoh//5IamYlQ8KiEfizndlSazOWEUVHUaxmItDrdNujAL+cTQUVYMt5skfBiB9XEnuH6uRn
	EJVSP8SrOiuK1Eq8njg==
X-Received: by 2002:a05:620a:390a:b0:949:3066:5563 with SMTP id af79cd13be357-94ae6f6ce7cmr450571485a.74.1796999117904;
        Fri, 11 Dec 2026 06:25:17 -0800 (PST)
Received: from localhost.localdomain ([2600:4041:5c28:200:c579:420e:c171:2146])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94ae4c01c7bsm246017585a.23.2026.12.11.06.25.16
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Fri, 11 Dec 2026 06:25:17 -0800 (PST)
From: Andrew Stellman <bugs@stellman-greene.com>
To: "Michael S. Tsirkin" <mst@redhat.com>,
	Jason Wang <jasowangio@gmail.com>,
	=?UTF-8?q?Eugenio=20P=C3=A9rez?= <eperezma@redhat.com>
Cc: kvm@vger.kernel.org,
	virtualization@lists.linux.dev,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] vhost: limit indirect descriptors walked per chain
Date: Fri, 11 Dec 2026 09:25:16 -0500
Message-ID: <20261211142516.94046-1-bugs@stellman-greene.com>
X-Mailer: git-send-email 2.53.0
X-Mailing-List: virtualization@lists.linux.dev
List-Id: <virtualization.lists.linux.dev>
List-Post: <mailto:virtualization@lists.linux.dev>
List-Help: <mailto:virtualization+help@lists.linux.dev>
List-Subscribe: <mailto:virtualization+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:virtualization+unsubscribe@lists.linux.dev>
List-Owner: <mailto:virtualization+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

From: Andrew Stellman <astellman@stellman-greene.com>

vhost_get_vq_desc_n() follows NEXT on a descriptor that also has
VRING_DESC_F_INDIRECT set, and get_indirect() applies its 65536-entry
limit to each table separately. A guest can chain up to vq->num
indirect tables in one request and make the worker walk all of them.

Count the indirect descriptors walked for the whole chain and fail the
request with -E2BIG above 65536. A chain that walks more than 65536
indirect descriptors in total is now rejected; VIRTIO 1.3 2.7.5.3.1
forbids setting INDIRECT and NEXT together, so a conforming chain has
one table.

The issue was found by Claude Opus 5.5 and Claude Sonnet 5.5 running
Quality Playbook, an LLM-driven code review tool:
https://github.com/andrewstellman/quality-playbook
The fix was drafted with OpenAI GPT-6 (Codex), and this changelog with
OpenAI GPT-6 (Codex) and Claude Sonnet 5.5; both were reviewed by me.

Fixes: 3a4d5c94e959 ("vhost_net: a kernel-level virtio server")
Signed-off-by: Andrew Stellman <astellman@stellman-greene.com>
---
Tested on mainline b3b75d4f18c4 in arm64 QEMU/HVF with KASAN and
preempt=none: before the patch, a request chaining 256 tables on a
256-entry ring took 0.376 s and one chaining 1024 tables on a
1024-entry ring took 1.484 s; with the patch the request was rejected.

A reproducer is available on request.

 drivers/vhost/vhost.c | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/drivers/vhost/vhost.c b/drivers/vhost/vhost.c
index 241a2e2a6e24..c71f20e6c607 100644
--- a/drivers/vhost/vhost.c
+++ b/drivers/vhost/vhost.c
@@ -2829,7 +2829,7 @@ static int get_indirect(struct vhost_virtqueue *vq,
 			struct iovec iov[], unsigned int iov_size,
 			unsigned int *out_num, unsigned int *in_num,
 			struct vhost_log *log, unsigned int *log_num,
-			struct vring_desc *indirect)
+			struct vring_desc *indirect, unsigned int *indirect_total)
 {
 	struct vring_desc desc;
 	unsigned int i = 0, count, found = 0;
@@ -2871,6 +2871,10 @@ static int get_indirect(struct vhost_virtqueue *vq,
 			       i, count);
 			return -EINVAL;
 		}
+		if (unlikely(++*indirect_total > USHRT_MAX + 1)) {
+			vq_err(vq, "Too many indirect descriptors in one chain\n");
+			return -E2BIG;
+		}
 		if (unlikely(!copy_from_iter_full(&desc, sizeof(desc), &from))) {
 			vq_err(vq, "Failed indirect descriptor: idx %d, %zx\n",
 			       i, (size_t)vhost64_to_cpu(vq, indirect->addr) + i * sizeof desc);
@@ -2949,7 +2953,7 @@ int vhost_get_vq_desc_n(struct vhost_virtqueue *vq,
 {
 	bool in_order = vhost_has_feature(vq, VIRTIO_F_IN_ORDER);
 	struct vring_desc desc;
-	unsigned int i, head, found = 0;
+	unsigned int i, head, found = 0, indirect_total = 0;
 	u16 last_avail_idx = vq->last_avail_idx;
 	__virtio16 ring_head;
 	int ret, access, c = 0;
@@ -3013,7 +3017,7 @@ int vhost_get_vq_desc_n(struct vhost_virtqueue *vq,
 		if (desc.flags & cpu_to_vhost16(vq, VRING_DESC_F_INDIRECT)) {
 			ret = get_indirect(vq, iov, iov_size,
 					   out_num, in_num,
-					   log, log_num, &desc);
+					   log, log_num, &desc, &indirect_total);
 			if (unlikely(ret < 0)) {
 				if (ret != -EAGAIN)
 					vq_err(vq, "Failure detected "
-- 
2.53.0

