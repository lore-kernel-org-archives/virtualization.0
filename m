Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796999122;
	b=N4WrUX6XUj5iLtzHa/23U4YrLjA2Gyysc5ef65t+GbceGlVREVfrcT+/5qe1Pj7YVkOT
	 1iVIAxfnRwbDsMTpltJ0x5n6C87rScOJnIOHJ/Tzh1BMqOJkYUl+9vCZkTjP49CU2h8Dl
	 yStsKt0K7+XlMqzulc9udSdi4XyaE3tgi+YZbwrV1zWSHfSrWhUBuYuZJSEWvJ9I6L88k
	 +tOXBCuy4FSoOGTBDm5ivo0kblZEqRMd09sWg0OOaBW+Vlb8pJ7FfD2WzRRUe5kbIU5JI
	 E1m8TNjk+414Ffo1ihnNbomqQBQq8UNYB10lQhS2NbOFtXDpsAPJJxXazKvuju7rlJg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796999122;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=n8tjdclN2fR4yoNV5OayJSk6RqFL9Sv8wIn0uMYt8sc=;
	b=eYIyp3YaJJK2x823uDn9Kp/zdbU6rWWx7qug4RqyvFxNCeYWcNfkO2LhgKkJ1hZ7t+Y3
	 XksKuwBq/ZBI8emiUSk3v7mzsIS3R/JS/3M4AYHnAUEO9tYpl0p7Hhtg9BmRoEM1kJ/AV
	 pY+Nk5RodNVuP7c1fijuPcf9E0Ithw3GkIhv1OCU2Db0y/W0OoW3Fp2Me/crJqeLElsqR
	 b+0n+w1Q0RMKSw3LVr+aq/OpiesDCUYffV30U4CTxSi4No+PGnEbnW9ca2GtX0CCE26m3
	 AbbMd4sfNVRvv6ayd6jEfTbg++oMKxPW26e22sjoAqHiN8PcHHM7rA0iBxHL4JuEqxA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=stellman-greene.com;
	spf=none smtp.mailfrom=stellman-greene.com;
	dkim=pass header.d=stellman-greene-com.20260707.gappssmtp.com header.i=@stellman-greene-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=AaJ8kdNT;
	arc=none smtp.remote-ip=209.85.160.172
Received: from mail-qt1-f172.google.com (mail-qt1-f172.google.com [209.85.160.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CE362606A33A
	for <virtualization@lists.linux.dev>; Fri, 11 Dec 2026 14:25:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CE362606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=stellman-greene.com
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=stellman-greene.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=stellman-greene-com.20260707.gappssmtp.com header.i=@stellman-greene-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=AaJ8kdNT
Received: by mail-qt1-f172.google.com with SMTP id d75a77b69052e-5364d86f7f0so9922671cf.1
        for <virtualization@lists.linux.dev>; Fri, 11 Dec 2026 06:25:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=stellman-greene-com.20260707.gappssmtp.com; s=20260707; t=1796999121; x=1797603921; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=n8tjdclN2fR4yoNV5OayJSk6RqFL9Sv8wIn0uMYt8sc=;
        b=AaJ8kdNTqawIF5zbTOuLjCOf0+mYtvQfTW/SjWA+NZcALy8jN5lhrFuQeomocGd5Hv
         0q+qHaD0lSFpnVBrxWkCHUSbAPtDaxm+T6oAwJg8MU3YQthSjMXwasjVl0jQ6qRHgK+M
         3zp/3UW67uV5BD9gnfXPwWHvITh9OH/Vdcp/9mGfWEZFoHX9QFrUZddMUn2JqCUhjNSk
         z4gtQEg0XkJkfkfXuIdACRSOZ4qHZihQ7NwO7Bm1wpOcPU5/IEQQCQreki3VLyPEgHg8
         NNTG5pI+3xamkceEblbPXof2Wcp8yA6FS5JbqerDtVuJIuI++IGn4dj/wSWdJu3Cl90j
         ndUg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796999121; x=1797603921;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=n8tjdclN2fR4yoNV5OayJSk6RqFL9Sv8wIn0uMYt8sc=;
        b=D4SHg8qjj4rzG23UNv82wEQiLJ39739ciFUsoiZfVF/khu8lOCa8p3JNn04RiCYF/K
         onQ3T59drMSCVLv+Ufd+7C8fEOpD5XtD8U+G6VUqhG8B3B4kArbDobPVodPpWF/6UxpX
         /ctDSVkxUkn8yQWzaATX4+PVDIGBItiQN2dUldLHWgSyDJVTerl+f18PgjQ1JwuoLwTS
         tWcHQ/iRv/lD295/HOyGlpiJpSIhkrlgQfYsu4yiwUKTDTTguBaRQuhSMHUe9OGOgSPD
         N0Qk2sFDwOgIWr2V6LthTTLgy4++m5NSQzcswV89W/s8l4044gPcvyOR8+oCISdsdPxs
         AQlw==
X-Forwarded-Encrypted: i=1; AL+hErHpvz+I2V30XMV7fJPsyhjoAEGF3RDNYqXqiKmQJIphdd7KhVoRanxtDHyzcEsJtgA9UXCxytK8FUIlGj9irA==@lists.linux.dev
X-Gm-Message-State: APuU4Z+Yny6l6a1VsOj9qKGEaNxpChBals7s3cU5IFQm9NCcpCU5aaad
	OYnHEkeJlTSPs/jKxgmpv4IWkgVQXs3jiaYH3fCl917MFpnHcWS0iBB27fro4SxP2Co=
X-Gm-Gg: AZFdTZfVcKlLvGF791R7fjRjNUDWXzi+QII8N30rep9XtUkvlmmE6yjJHYSBNBz0Bdx
	MrMAyDKwprd5Y0jfPKXlL8ZpvMaNOsyDV5JnbnTKnuj8WGSVKFVNRsgTMzQvrTJn29mpL0CZvwh
	P6ih4UC0EKZshuHcDhmiZcEVX64zrdpqkon6KXwtPaRGC48tH2kJ+pqmDbbXoWLC3duBAYqBJXZ
	lTeiXSkWE/dz2NC2i57No8dgfmqvSo6pUnpetuWzkBUwsYupT++lCFZsmO2qQIuSDpQ98EiMW/o
	mFWhwX77dwvKO1wIyPLwxaR6VkNjjo31hOK7cEsOl5p7y1d6qsGF1eQ6yoZ5ZEYXB7TFCEypIHc
	aQCvpr2jHNh/8ZdBTQmch4cGQ/wxbREcnZkpKtWPcDHnKIvrvSavQ6xkZV+IZ6L1vJsDQrt+Btx
	1jYzDhWiElb81QUO2CT9qMVXfRXV3pWMOIp7JjzqDkDfAc79bWdJql8g7Akh77LQwnOpbmxw9bI
	rgHjUpraHPqtkZeTqnV+IXBfEOX/uy0ehnrNHAfSs6KosPfqJxJhOc2oasjTpkPGMwENrzG5gPb
	C/Ev1TV6yzg8tykPOmK1he97LhGdnWdKLahOVvZ91eQKhOgq0/rSNj7CE/A99LiHso/BivXx
X-Received: by 2002:a05:622a:164f:b0:537:b9f5:cd69 with SMTP id d75a77b69052e-55e9913a0d4mr53422481cf.75.1796999120607;
        Fri, 11 Dec 2026 06:25:20 -0800 (PST)
Received: from localhost.localdomain ([2600:4041:5c28:200:c579:420e:c171:2146])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-923e3efcd95sm22146616d6.36.2026.12.11.06.25.19
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Fri, 11 Dec 2026 06:25:20 -0800 (PST)
From: Andrew Stellman <bugs@stellman-greene.com>
To: "Michael S. Tsirkin" <mst@redhat.com>,
	Jason Wang <jasowangio@gmail.com>,
	=?UTF-8?q?Eugenio=20P=C3=A9rez?= <eperezma@redhat.com>
Cc: kvm@vger.kernel.org,
	virtualization@lists.linux.dev,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] vhost: log all IOTLB segments of used-ring writes
Date: Fri, 11 Dec 2026 09:25:19 -0500
Message-ID: <20261211142519.94248-1-bugs@stellman-greene.com>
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

With a device IOTLB, log_used() stores the segment count from
translate_desc() in ret and then reuses ret for each log_write_hva()
result. The first successful call sets ret to 0 and ends the loop, so
when dirty logging is on and a used-ring write spans more than one
device-IOTLB mapping, only the first segment is marked in the dirty log.

Keep the segment count in a separate variable.

The issue was found by Claude Opus 5.5, Claude Sonnet 5.5 and Claude
Haiku 5.5 running Quality Playbook, an LLM-driven code review tool:
https://github.com/andrewstellman/quality-playbook
The fix was drafted with OpenAI GPT-6 (Codex), and this changelog with
OpenAI GPT-6 (Codex) and Claude Sonnet 5.5; both were reviewed by me.

Fixes: cc5e71075947 ("vhost: log dirty page correctly")
Signed-off-by: Andrew Stellman <astellman@stellman-greene.com>
---
Tested on mainline b3b75d4f18c4 (after 7.4-rc6) in arm64 QEMU with
KASAN: with dirty logging on and a used-ring write split across two
IOTLB mappings, the second page was written but its dirty bit stayed
clear before the change and was set after it.

A reproducer is available on request.

 drivers/vhost/vhost.c | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/drivers/vhost/vhost.c b/drivers/vhost/vhost.c
index 241a2e2a6e24..2fa4e8a46a41 100644
--- a/drivers/vhost/vhost.c
+++ b/drivers/vhost/vhost.c
@@ -2625,17 +2625,17 @@ static int log_write_hva(struct vhost_virtqueue *vq, u64 hva, u64 len)
 static int log_used(struct vhost_virtqueue *vq, u64 used_offset, u64 len)
 {
 	struct iovec *iov = vq->log_iov;
-	int i, ret;
+	int i, n, ret;
 
 	if (!vq->iotlb)
 		return log_write(vq->log_base, vq->log_addr + used_offset, len);
 
-	ret = translate_desc(vq, (uintptr_t)vq->used + used_offset,
-			     len, iov, 64, VHOST_ACCESS_WO);
-	if (ret < 0)
-		return ret;
+	n = translate_desc(vq, (uintptr_t)vq->used + used_offset,
+			   len, iov, 64, VHOST_ACCESS_WO);
+	if (n < 0)
+		return n;
 
-	for (i = 0; i < ret; i++) {
+	for (i = 0; i < n; i++) {
 		ret = log_write_hva(vq,	(uintptr_t)iov[i].iov_base,
 				    iov[i].iov_len);
 		if (ret)
-- 
2.53.0

