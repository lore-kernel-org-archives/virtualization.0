Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798636484;
	b=SPv3OW4gl5a9CADQSuyyIoxaAM5J3yopuPVhDBTGBtFZ9kxXtosj6HOCKGc2RRQKhC8Y
	 2wp2eOkwt1Ttwnq6o/lGqMKT79xcblzi0kcidFYjN9SH/0pFur5TUQGPlGh3pr6r6eCij
	 uZz2bwoPT6bYpMWlSqyqrHfShy9dDt56AQJss7YPVqDyAPwJfkeVHUfkk0pRmk/2W5zCP
	 F7qBPoVRvv5MZq1yjmxcLTeljOSi/C0px/74Jt+79TKNEu/bLTcJRfZCi+7pif4d6TT/p
	 meo4K7l42q0Yi5omH2o3dk2ZnPCyUthnyzg5GXAWNMJsTcXW0iCCFw9GnHL5F4dHm3w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798636484;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=iN8Ld5ZpFrqgPJasD39QIk++z+GZUAbWLglaTBoXCOs=;
	b=BO5GTnDjZX5FqygGdOXcyWAe3nDPnj1eUxSEHTNk8uC5ADAegiML828sfUsbj8PxsQMT
	 Z4p1vsSQShDfpQkD+KhJpTLCnrVVx4mM0pXRv5mm3czgoCqPbzBhhVujO7EDdk/dadPGy
	 rbypqAFEwBp2LAlAc+xpRR0TgBDE1YO+j1ZA1/9JzJbi2vIbIsV6VqJgPRkIQCruCfbY5
	 V8JrZCR2R0sZkBg+MpMjVR3cKgJoOypi88e7SL4ReaiJWdZHK5/bc7v8VkLQFC/AaMCi5
	 bmpBQyfNuz1jSb3GkRPDdzFTw/TAKoBG6/4nK/WLwHo7R1TBa3VqMf+z5K6vDBeQSCg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=isslab.korea.ac.kr;
	spf=none smtp.mailfrom=isslab.korea.ac.kr;
	dkim=pass header.d=isslab-korea-ac-kr.20260707.gappssmtp.com header.i=@isslab-korea-ac-kr.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=OW5lyyh+;
	arc=none smtp.remote-ip=209.85.214.181
Received: from mail-pl1-f181.google.com (mail-pl1-f181.google.com [209.85.214.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 683CB606A684
	for <virtualization@lists.linux.dev>; Wed, 30 Dec 2026 13:14:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 683CB606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=isslab.korea.ac.kr
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=isslab.korea.ac.kr
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=isslab-korea-ac-kr.20260707.gappssmtp.com header.i=@isslab-korea-ac-kr.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=OW5lyyh+
Received: by mail-pl1-f181.google.com with SMTP id d9443c01a7336-2f47a86637fso36671405ad.1
        for <virtualization@lists.linux.dev>; Wed, 30 Dec 2026 05:14:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=isslab-korea-ac-kr.20260707.gappssmtp.com; s=20260707; t=1798636483; x=1799241283; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=iN8Ld5ZpFrqgPJasD39QIk++z+GZUAbWLglaTBoXCOs=;
        b=OW5lyyh+C8lBOcYhTwQKoiaQ6WyF2sSpa0D+bYfbST3Gq84vizem4ouwq2bhIVXSHk
         GtL1DkzcrP7OnTG8DX/ervWQdzUMwIOjilWK234Y8BCcVhjMt0N0Y4bo262GGZYMWO61
         L3thVe6JcXV2cQY74uuiZQI65N2R2YcWKBvxZEr7N/M3R2IjqSHrTLhh/ZXjZNEGMF+K
         fMTM9iF4Fp3pxMovc/NZoCZDXTyFWhd3CCP4QL2BB2flhDsnClOKNvH4YloFDmbdXeKP
         JFSPyS7bl+S8XNW18OnhEtR4K1vkxL7zFtvymMmh+dlsZ30RQ2OwP5vbmrsMRyeXhnMl
         rdUg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798636483; x=1799241283;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=iN8Ld5ZpFrqgPJasD39QIk++z+GZUAbWLglaTBoXCOs=;
        b=D+GwENa9Z9fr2qwzvYIbH0wnYhv4qMfKZMOWmXT7TSW8we4dK3zWlgeJRueJzxc6lS
         WwmOPBCJ1fKJX7CRI5Vc3ByW8DnWDwCUFqx75AgiGWNM6SHX958VDwldrR//4nI5lfzY
         MqF+jwW8TPW4Sk0kQLneVL/jq7x100oTtoPXRmkX9w7+t0TFp9xjMoNGe4M9pxU5Rpch
         XEdlvPulROXT5C5uPSi1YMdW5ekNQLNxTMQDhT9SGH+5oseV9kuIochLDbGc4lYh/DXb
         /UQWqhqMe6AWBnsCwSRhf6xJ9TSh2Rz1bdUprGYb5zrn5UoSgAewERh9DVomOzeQYpG/
         1DhQ==
X-Forwarded-Encrypted: i=1; AL+hErHiOXwmbdyK/6XdGmn8TgpFHXLThxAZToMopW5WSf1QWI+YiZSPoeOvAV5Liepqfx8DfKQmOupSJChGHB7P0A==@lists.linux.dev
X-Gm-Message-State: AB4q+uEdVr6mF2F0Xrc77sMc5Pa5ZvlEFhIw9h1thePWvOIzJLy+MyUJ
	7YZViRYPSaYEyFAUE/6YMvqxofgJa344x5/OFzulItAD+ucpNrt5ngFG/g5xmzKPIIg=
X-Gm-Gg: AZFdTZchxBSSMuE/lNHsJT/4c49wwL6DCm+9KkBg7zHUhkiKqsMK9ncJNUqURJE48e8
	wnEHewNeC1obE+VYxcgSXQrCMNcdBOHscNZzgFFEsgBj2XkCdLyvEJPRueq0af79mdpYGk5ZW1/
	Jmp7mIC/LTDO/VUrQmvBUkkIo/xYjnUAw1gzsIbYdlworE8nMfPRLmvhomJE0Sr7cDuK1DFW09J
	kWMoDV9I32rc4LLZb/vt9w63wvq0pFCnsltadelVn4I+adSYu+U6HNftF/tiLXuIDY2kCl26wjV
	p7eeGY77XWf/XIVkvxYGXjM3NcYGCjP4M8USwEE4+JkITQMe8gRa7t5UCxl4VXl464KYZMuIVcc
	D77kCBDfZuMaM3RrmnysM3IxB2csRJAwzJWTnBOL7xalF8Aoe/KI6nzkiBD1y20bI5Ou3oevE08
	QMAurkODNQ0xt+vIBhdZw1C45In2teCAxsykKhnH5QhYhyxyKZYdB/zRU3w4QFyzqpvvn8y+FKe
	fiuXiA6FHN8y+WquzY/9ehr8gn7ypt3HSAphhomuD63oaGdIdwz/UklJ2XXfq/Ol5fbnP2ageI2
	FGkrTI+f97pK33FJxNrcgf1cp5IcXm+wCKhVeVYL8/7sefBr3fMFw+N42d3/Srp4L7bOftUk3eS
	CBmEHU7asnQNObIFYfRW9MzXhCU8ZXoSAKuyCXCYCSdvPb5jqsbWUzNAbuq8=
X-Received: by 2002:a17:903:46c8:b0:2f7:61a8:24ef with SMTP id d9443c01a7336-2f7722fc8b7mr227442015ad.15.1798636482580;
        Wed, 30 Dec 2026 05:14:42 -0800 (PST)
Received: from yhlee-960QFG.Davolink ([2406:5900:1044:110c:2f77:7661:db4b:7d2b])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f7165f8cd7sm216154695ad.53.2026.12.30.05.14.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 05:14:42 -0800 (PST)
From: Yehyeong Lee <yhlee@isslab.korea.ac.kr>
To: jpb@kernel.org,
	mst@redhat.com
Cc: joro@8bytes.org,
	will@kernel.org,
	robin.murphy@arm.com,
	eric.auger@redhat.com,
	virtualization@lists.linux.dev,
	iommu@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: [PATCH] iommu/virtio: copy device-provided probe properties before reading them
Date: Wed, 30 Dec 2026 22:14:31 +0900
Message-ID: <20261230131431.2564190-1-yhlee@isslab.korea.ac.kr>
X-Mailer: git-send-email 2.43.0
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

viommu_probe_endpoint() walks the PROBE response in place and reads the
property header and the RESV_MEM payload directly through pointers into
the probe buffer. The cursor advances by a device-controlled length, so
those pointers need not satisfy the alignment the property structures
declare, and reading members through them is reported by
CONFIG_UBSAN_ALIGNMENT as a misaligned access in viommu_add_resv_mem()
and in the property walk.

Copy each property into a correctly-aligned on-stack structure with
memcpy() before reading its members, so no member is accessed through an
under-aligned pointer. With CONFIG_UBSAN_ALIGNMENT=y and a probe buffer
that places a property at an odd offset, this removes the
misaligned-access reports; the parsed reserved regions are unchanged.

The driver only builds on HAVE_EFFICIENT_UNALIGNED_ACCESS architectures,
so there is no functional change there beyond the copy.

Signed-off-by: Yehyeong Lee <yhlee@isslab.korea.ac.kr>
---
 drivers/iommu/virtio-iommu.c | 33 +++++++++++++++++++--------------
 1 file changed, 19 insertions(+), 14 deletions(-)

diff --git a/drivers/iommu/virtio-iommu.c b/drivers/iommu/virtio-iommu.c
index 8f50aff69a28ef..4ace4dbaed5be5 100644
--- a/drivers/iommu/virtio-iommu.c
+++ b/drivers/iommu/virtio-iommu.c
@@ -480,30 +480,32 @@ static int viommu_replay_mappings(struct viommu_domain *vdomain)
 }
 
 static int viommu_add_resv_mem(struct viommu_endpoint *vdev,
-			       struct virtio_iommu_probe_resv_mem *mem,
+			       const void *buf,
 			       size_t len)
 {
+	struct virtio_iommu_probe_resv_mem mem;
 	size_t size;
 	u64 start64, end64;
 	phys_addr_t start, end;
 	struct iommu_resv_region *region = NULL, *next;
 	unsigned long prot = IOMMU_WRITE | IOMMU_NOEXEC | IOMMU_MMIO;
 
-	if (len < sizeof(*mem))
+	if (len < sizeof(mem))
 		return -EINVAL;
 
-	start = start64 = le64_to_cpu(mem->start);
-	end = end64 = le64_to_cpu(mem->end);
+	memcpy(&mem, buf, sizeof(mem));
+	start = start64 = le64_to_cpu(mem.start);
+	end = end64 = le64_to_cpu(mem.end);
 	size = end64 - start64 + 1;
 
 	/* Catch any overflow, including the unlikely end64 - start64 + 1 = 0 */
 	if (start != start64 || end != end64 || size < end64 - start64)
 		return -EOVERFLOW;
 
-	switch (mem->subtype) {
+	switch (mem.subtype) {
 	default:
 		dev_warn(vdev->dev, "unknown resv mem subtype 0x%x\n",
-			 mem->subtype);
+			 mem.subtype);
 		fallthrough;
 	case VIRTIO_IOMMU_RESV_MEM_T_RESERVED:
 		region = iommu_alloc_resv_region(start, size, 0,
@@ -536,7 +538,8 @@ static int viommu_probe_endpoint(struct viommu_dev *viommu, struct device *dev)
 	size_t cur = 0;
 	size_t probe_len;
 	struct virtio_iommu_req_probe *probe;
-	struct virtio_iommu_probe_property *prop;
+	struct virtio_iommu_probe_property hdr;
+	const void *prop;
 	struct iommu_fwspec *fwspec = dev_iommu_fwspec_get(dev);
 	struct viommu_endpoint *vdev = dev_iommu_priv_get(dev);
 
@@ -560,18 +563,19 @@ static int viommu_probe_endpoint(struct viommu_dev *viommu, struct device *dev)
 	if (ret)
 		goto out_free;
 
-	prop = (void *)probe->properties;
-	type = le16_to_cpu(prop->type) & VIRTIO_IOMMU_PROBE_T_MASK;
+	prop = probe->properties;
+	memcpy(&hdr, prop, sizeof(hdr));
+	type = le16_to_cpu(hdr.type) & VIRTIO_IOMMU_PROBE_T_MASK;
 
 	while (type != VIRTIO_IOMMU_PROBE_T_NONE &&
-	       cur + sizeof(*prop) <= viommu->probe_size) {
-		len = le16_to_cpu(prop->length) + sizeof(*prop);
+	       cur + sizeof(hdr) <= viommu->probe_size) {
+		len = le16_to_cpu(hdr.length) + sizeof(hdr);
 		if (len > viommu->probe_size - cur)
 			break;
 
 		switch (type) {
 		case VIRTIO_IOMMU_PROBE_T_RESV_MEM:
-			ret = viommu_add_resv_mem(vdev, (void *)prop, len);
+			ret = viommu_add_resv_mem(vdev, prop, len);
 			break;
 		default:
 			dev_err(dev, "unknown viommu prop 0x%x\n", type);
@@ -584,8 +588,9 @@ static int viommu_probe_endpoint(struct viommu_dev *viommu, struct device *dev)
 		if (cur >= viommu->probe_size)
 			break;
 
-		prop = (void *)probe->properties + cur;
-		type = le16_to_cpu(prop->type) & VIRTIO_IOMMU_PROBE_T_MASK;
+		prop = probe->properties + cur;
+		memcpy(&hdr, prop, sizeof(hdr));
+		type = le16_to_cpu(hdr.type) & VIRTIO_IOMMU_PROBE_T_MASK;
 	}
 
 out_free:

base-commit: f3d33255bcf9160bf76d7e319efed01da63133de
-- 
2.43.0

