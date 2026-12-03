Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796274475;
	b=I/GvTAnw2p5xDAnrKmj7ctr2fVZ2K/i2M9ohF3HPgYnEo38hA+6U15hTOWJWPGmXBpLr
	 FaViROEzJAOwhyYRCHq4kCB5aqj5xzDMQUw+GAnG2GxMmrlHCGG5x18gr0YjnG1t0BgC4
	 sa7Yqxwuhn/U1Tf5tjDMsr9mfmun8Ll+H308F2rym5n5pd5PCRzbw80hJ3WUDMhOMb7Iq
	 Igx+BRDR7M+T1MJ22lwBjUQvqnj3jcnTGQVVkjOo2f4/rHgsJUANkL+y2gv/NFiBZih6Z
	 hAROAkXAUkXOVkqMgkYH3poHmX1J0WZCEupYQoxrHnomAx3Kqo1AbLLfh6acr92l68w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796274475;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=5vQt1ISS3ZKzlf9OLYONVsKOVBR3McT4QT/i3zTiq44=;
	b=jK7kO5Nb3yAlmluNNHZkPE3LPsfO+cpoSWUfDb0avvlniOPOH5+vq1z0VJbdDcDFgrPD
	 3Ifhuiy8X7mlw6ZSbJI5LK+em0M2PvC6mJI+WG77VtwBS0bAoUV6tV45n2ZBsERbc9ONA
	 tHLEb3QBLIA3ZHg9IfOvc1UmQAVNYVStG1+wJ3NU/8yg3s0HOCRWjk+48M4yMWeWWzt9m
	 jQ4DtGu/2k6hn2kGtUNYzwTOk9KPta97PjHJa9Uvn6Aw3+X5NqCoZlSoi9DiIT+oMl1n+
	 dzj6B+XYdqc15ACoWkRfU3eiS9AhOozFfTyZOYSotXzRTVFQLV6JC3UJb86vn7Mm/1w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="j938mh2/";
	arc=none smtp.remote-ip=209.85.210.46
Received: from mail-ot1-f46.google.com (mail-ot1-f46.google.com [209.85.210.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 63973606A32D
	for <virtualization@lists.linux.dev>; Thu,  3 Dec 2026 05:07:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 63973606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=j938mh2/
Received: by mail-ot1-f46.google.com with SMTP id 46e09a7af769-85ac281604dso7173216a34.0
        for <virtualization@lists.linux.dev>; Wed, 02 Dec 2026 21:07:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796274473; x=1796879273; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=5vQt1ISS3ZKzlf9OLYONVsKOVBR3McT4QT/i3zTiq44=;
        b=j938mh2/T4+ZM2/jWdiwwfW94pfFnja2U4r2Xw7VZIeBX3jANETTzoHWjscMcyfX+1
         vwZXiv9mSSWz2IRfhK5SKNhnoCz1jQqHymhB5bOhBFa6yAh/zgICcD4d6q8UPZVD6BWu
         gaFelydLOA3UBndsXaKXRq3ccbpteux9AZ1skLviP0i4+nKofijPN4JvlSMQ4zZcvqGW
         N+7Rk1KQQxgVB7cbPtGjds6ypnn0sSwfRijjKn2JkIwmi9AyyIDLlOtiovjIZDyfAVPk
         fhtMXu3Z1WAyynfyZ8dR0ErkYvqtB22dn1d9CSnWCmJ5MGQB7rG2mRK6PM7BwiwSFGnn
         4FCg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796274473; x=1796879273;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5vQt1ISS3ZKzlf9OLYONVsKOVBR3McT4QT/i3zTiq44=;
        b=BOwYB6TOCkRi73fy1IYKSZSpn7XbHFOEd3BUEobEzwW/Z1n5SqM+4z2Fs6eJazEyu3
         x4EMyiStc6bFA19hxjU75Qv2lX9oejdx/S3koSyW/uTX5YjkXy+K/mT1RlEEA5ZOa6KJ
         zbKTxSvrFTVunhb9XTX+Uh3pYKQSIV86mDL2eU1RxzRlc7m6dOuJNJOCqrcsNJ8KE90v
         xJbkCG45hwuNTHyqONxrBrEsa71m2I799efrg4xrUoPxQ/3wKTQZs0tVNzqsIfjzL210
         7QRifP+h/O1QkUAz/bHd+R9/ol5AjLeDjxj+m6iwoUyRpmwaf0Cr4FR0lcnLKd1NqaLz
         sgNA==
X-Forwarded-Encrypted: i=1; AL+hErEcvuLHNcJgPUcwRXHunA079ToHm523uEm7zZEwxr4KrdKBgtkq1Ads4/ROke5IicM5E/FAl8gBC/C3GFj/VQ==@lists.linux.dev
X-Gm-Message-State: APuU4Z99NKlXHkiOxOZVX1nijq/TyNG2xzm5h49Onw7LN3GXzizXPWuf
	di/8FgIV/JDplRwxDgoPBitUoRcdb/ISX9uUls54MGV6JUt6Nq1o8UHx9LbzCQ==
X-Gm-Gg: AZFdTZcSxPz8tS01v07olF673TjSE9K+RGAVsx0TEAdnguuSWKG0P8pQ5XPhanxkZVU
	FcPPx54UP4elzXJmxboGSFlmPqyAaVQaWQWBQbKmtADF+kIV85ahDiHXhiX4UBJFS/7E9rTu6pm
	vTolplDVjub49ZneOt6ytcUMGsg6W2jjCWVX+IfZUdNyRsL99vONbfe8MOMMyeQUJKHGdRHCDRZ
	WyyQ1aqyFKWvgofInFm2TdIFDxAAj9PlEU2KYGFuwjy4Z+C1KEDrqVRrBOobGfy3qpBykaKrSig
	+dWWZEuuFXCHYj47IHL55YIzNGHOJlPRAGo47A3l3GCz4B2vNwoPgd4bM3dUAKUiwQOcACan7ae
	2uuchaJMVZ0zMBf6RtMnJlCo+g4hWQ19gBml1OlZX30TBn5uDdP2q+PMp+vYXKliABAklAKPgL8
	ZwjU/o4tOxOp++2kITv2V339vNkUgFkNjpAOxmi6xIxePOC6u4FzUYkORwbevxjCpDAUi/mlTtT
	D56ptgJa2AY6xvOBJgrVEI89NyPD8dLl8cI0PilBKjvoNCzHtgSzhZezs1n7Du1mfE5wHnF/C0v
	Yfc/gmcL0z4zDD8Fx4NPIb4KL3q/wGaNp0FZnIO4iuZ/EM7eOsh9rNT+iP+BOxD1txfPOjEni6z
	xatjv+ur0XFQCRctWgrh+QXKF74EiOKsk6O0B9ecCBsi+o3sgmIYWIh0rDyMFiHv9neM=
X-Received: by 2002:a05:6830:a8b:b0:862:a391:3257 with SMTP id 46e09a7af769-86315a2d8c7mr39519301a34.28.1796274473302;
        Wed, 02 Dec 2026 21:07:53 -0800 (PST)
Received: from tempest-testimage-cc-centos9-stream-server-1191361818 (chi-dyn-129-114-108-164.tacc.chameleoncloud.org. [129.114.108.164])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-863607d0f48sm20847348a34.7.2026.12.02.21.07.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 21:07:51 -0800 (PST)
From: Yuho Choi <oss.patchbox@gmail.com>
To: Pankaj Gupta <pankaj.gupta.linux@gmail.com>,
	Dan Williams <djbw@kernel.org>,
	Vishal Verma <vishal.l.verma@intel.com>,
	Dave Jiang <dave.jiang@intel.com>,
	Alison Schofield <alison.schofield@intel.com>
Cc: Ira Weiny <iweiny@kernel.org>,
	"Michael S . Tsirkin" <mst@redhat.com>,
	nvdimm@lists.linux.dev,
	virtualization@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Yuho Choi <oss.patchbox@gmail.com>
Subject: [PATCH] nvdimm: virtio_pmem: reset the device if nvdimm_bus_register() fails
Date: Thu,  3 Dec 2026 05:07:44 +0000
Message-ID: <20261203050747.1683432-2-oss.patchbox@gmail.com>
X-Mailer: git-send-email 2.56.1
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

init_vq() enables the request queue on the device. If
nvdimm_bus_register() then fails, probe deletes the queue without
resetting the device, so the queue stays enabled and the next probe of
the device fails in setup_vq() with -ENOENT. Reset the device before
deleting the queue, as the later error path and remove() do.

Fixes: 6e84200c0a29 ("virtio-pmem: Add virtio pmem driver")
Signed-off-by: Yuho Choi <oss.patchbox@gmail.com>
---
I used an LLM to write and run the test below.

Tested on d06ce6f1eb5e in a QEMU/KVM guest with a virtio-pmem-pci device
and KASAN. A test-only module parameter made nvdimm_bus_register() fail
in the first probe; after clearing it, binding the driver again gave
(3 of 3 runs each):

  without this patch:
    virtio_pmem virtio0: failed to initialize virtio pmem vq's
    virtio_pmem virtio0: probe with driver virtio_pmem failed with error -2
  with this patch:
    the bind succeeds and nd_pmem namespace0.0 is created

No KASAN reports in any run.

 drivers/nvdimm/virtio_pmem.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/nvdimm/virtio_pmem.c b/drivers/nvdimm/virtio_pmem.c
index 3e06ff34c4af..e2b7fe50d181 100644
--- a/drivers/nvdimm/virtio_pmem.c
+++ b/drivers/nvdimm/virtio_pmem.c
@@ -117,6 +117,7 @@ static int virtio_pmem_probe(struct virtio_device *vdev)
 	if (!vpmem->nvdimm_bus) {
 		dev_err(&vdev->dev, "failed to register device with nvdimm_bus\n");
 		err = -ENXIO;
+		virtio_reset_device(vdev);
 		goto out_vq;
 	}
 

base-commit: d06ce6f1eb5eeffd4ebcfde345dc34a98131d106
-- 
2.56.1

