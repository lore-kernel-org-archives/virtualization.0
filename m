Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796841362;
	b=QadQ5mUYKUtDxqJ5MdeAXGTS8fAplE/9fLFYrv84CTPmvYlea7NZM0y3UuRNQI7nvmBw
	 3i23hfO3dOnL2zCS59YgdDXVauXjiJQ2sERabXBpB55nOA6GbTJGViIk3K4OouJjctpdP
	 MzXoQs1u+SMV6PDxZPtvcAwxqlIasX3dXQEJ57bFbgfk2jS/WVk5w1e4X16cqdomKxITm
	 YGNqf7fgJw25W2CGp+d84CBBkyBwj3YVqvfleh/f/6J0sOgVVgCZcWINQCTOcdPVwMzR8
	 tptEk4cn94O6XNW5WKC3FTniwK73WpcgKefma8SPWbdfCL5YQCeFn/EZs8DV4zVBwfQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796841362;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=RAcj0g2i7tW/L3jkBSjheQQ0fAscQzVO20EmqgRlfJ4=;
	b=1gMDrslP7dncVNZmDl5bKb9ygTJxy5eR8aXydLwjfph/B2SA3otCLRNkvRnpJSkVgUuO
	 hIHVBJgGT/mKQpWdfcwAjOq1G/5pumgoyoHxlBz9hIbdk0XKat+yhdkKGqZwgPJTBe5jX
	 f6Pcjwb3Ank95LS8nrruqaGAYNctILu7yB7dBEgNi1MF/pPZ0zLI14HacmM5stLYmaUUl
	 PFhdeZQ83TOAWfRprwyw3OzFOCN+4Dnk4tV3nr7+GqUh7Lz+wxXRtxFyuC0R6g7V3sbNp
	 XDMTC+P9DNOUvDwohYIKQTxeEFhobkl0WRYo2nqTk1TOOYaVsOi0kx3IznUS4OjmYKw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=UXmUQAaB;
	arc=none smtp.remote-ip=209.85.167.172
Received: from mail-oi1-f172.google.com (mail-oi1-f172.google.com [209.85.167.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4D81F606A32A
	for <virtualization@lists.linux.dev>; Wed,  9 Dec 2026 18:36:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4D81F606A32A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=UXmUQAaB
Received: by mail-oi1-f172.google.com with SMTP id 5614622812f47-53dbe9b8d6eso128238b6e.1
        for <virtualization@lists.linux.dev>; Wed, 09 Dec 2026 10:36:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1796841361; x=1797446161; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=RAcj0g2i7tW/L3jkBSjheQQ0fAscQzVO20EmqgRlfJ4=;
        b=UXmUQAaBY7k6PXXtsGCfFU2OHi+bYh5H85bdDlhYxFFmKHxmj+R9HaNmqby6WYNQx4
         PKw8eA9vx/d8ECwNHfXAzc4KKq9RXU3+4jzN66VhnKZCw3aJt4jzfD22jVrYxVtiUxX1
         mCsDff73y6+vV7gsDhME/RzFRl8Gv65DvhtVJG1N7t7ImiAP9STZDoUhj8ucJ2lBPcoW
         U8Zj70sdvVGKS0cPn2VHKrI02kdKc85UooXtegg8fLYXqJ/PZlCOOF5LbtNQikul6z2u
         eoZ3dhgs09vz2SRQwhO9TtlHDZwQF3WOH7zP6axVSjaLZJcHbgcfa6eR9tyxBzPTH8GC
         ZG+A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796841361; x=1797446161;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=RAcj0g2i7tW/L3jkBSjheQQ0fAscQzVO20EmqgRlfJ4=;
        b=CgO0hTuEJ1+sFZaiiPm1/WjYH6BQ/u8kJQmsJOpw7QAUhv3IhZVWTaA7ihUwkSZ1vu
         oXjigsp80eKfW1wZjcGN3z2ZQgawo5KI9BDvWm6Q+yvfopshVgVeCtJU9C5EghVGJu7o
         zKj+xK0yent8S07fwzwXUaHYe3sZGcca+0aVR5jyhhgpDK5x8aO6KZgIXBlXyW5f7tTW
         QXtF+TzMY1ytm7qTJ+qi0iAGVESmU6utg52hFKWlLQbA2AmR3tG8eSWuEHGE6aqb5YbQ
         xthuIom78sxKVjM+209KeuDrg6wbJMj22NpSHF9GoZXz3k5lXxsi9O11vi730AD7vAce
         5JIg==
X-Forwarded-Encrypted: i=1; AL+hErFDtJBgS7YOhDgCtym1Hij4VqGzVwihwumtBIASq0GSGKTH4MbtIlVgyeqPqkuJZydV6D0TlxrcjDzzPhBsOg==@lists.linux.dev
X-Gm-Message-State: APuU4Z/H7jO9BL0y6UwRJi+WNaAjiCw3b2urA6HxHCxRR3qvy3VeaIl3
	Q9AHRhFttyfwMd2H9uoAvObcY9JmiF7SMrGALCFb3ExuFujvt+MbL6qplOALJy7f/2/P/IfYn81
	vJaZKMZk=
X-Gm-Gg: AZFdTZc891POIUBqwvBrR1eMwg6N96eTsY6llaU4ZmQVHg5Mx9enjQQCwAtFeLmMSjV
	Bnusgr7DyypH+w97fed+xBqQ34kMYwqAQJ/pySV4k0JqfTG/OZxz0fHpHVILmXSs7JiapQgxE1q
	qqCMBPY3qtG8AG0ZbX4n0vAtf4RA7Nu9QVmn9VdrDuq7g0yltKRp3B79dDz9rzMV1rY32PCKkfS
	Q/tQ0/oQ98IPKi+VTPUBvu2TCSr0VfuWLO9O6ckoDbvJFdo5cEWM9WVaAvu4bvc4+TP2ZuiZ82v
	3LOBOA5MOOwNCdTOg7AUxR7ukJmwA9IF5EEuvUK2xO61S4pCVsYeLqvSsYawPtY2NaGwLxjIGoc
	BOJkzAFWGm7manAZI6C2RpA0z59uljCPkGFrIR4QgBKbsm5841HSa49UQATeR7ETjep3gVmsmPb
	1wJsWZkTaR/mM2DdIvivGP4DKvFQ5h4C4hEzik21AWFK6T8N3opK97XsGLCox1N2901UIn38gGz
	37XQ+bUoxlpdM6HuBNZ61j7nY6c0SejpevaCxZ/8bT9WarhQjX1vnK+YMiyWwG9FHtQllocjIBg
	Uv2VrPkcntJ8b0i2/XeAQvbT2mP2+fIQ8FWUHAMuepNnW2V0lED36hcYkv2wg6m8Gl8u3KFG/yo
	1/I4U/NCO6JPUiIffAQDit9hanuV2PTzIRtsJR/Izg6AEJjH2YXKCkcDFhFvkAwwR8Fns
X-Received: by 2002:a05:6808:c3ea:b0:4c3:cab9:2ab7 with SMTP id 5614622812f47-57faafdbf52mr286882b6e.31.1796841361339;
        Wed, 09 Dec 2026 10:36:01 -0800 (PST)
Received: from [192.168.0.102] ([96.43.243.2])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-57f9609a09bsm2136306b6e.14.2026.12.09.10.35.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 10:36:00 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
Date: Wed, 09 Dec 2026 11:35:52 -0700
Subject: [PATCH v2 4/5] vhost/vsock: honor IOCB_NOWAIT for IOTLB messages
X-Mailing-List: virtualization@lists.linux.dev
List-Id: <virtualization.lists.linux.dev>
List-Post: <mailto:virtualization@lists.linux.dev>
List-Help: <mailto:virtualization+help@lists.linux.dev>
List-Subscribe: <mailto:virtualization+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:virtualization+unsubscribe@lists.linux.dev>
List-Owner: <mailto:virtualization+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261209-nowait-vhost-v2-4-4fdb58124b3c@kernel.dk>
References: <20261209-nowait-vhost-v2-0-4fdb58124b3c@kernel.dk>
In-Reply-To: <20261209-nowait-vhost-v2-0-4fdb58124b3c@kernel.dk>
To: "Michael S. Tsirkin" <mst@redhat.com>, 
 Jason Wang <jasowangio@gmail.com>, 
 =?utf-8?q?Eugenio_P=C3=A9rez?= <eperezma@redhat.com>, 
 Xuan Zhuo <xuanzhuo@linux.alibaba.com>, 
 Stefan Hajnoczi <stefanha@redhat.com>, 
 Stefano Garzarella <sgarzare@redhat.com>, 
 Bobby Eshleman <bobbyeshleman@meta.com>
Cc: Jens Axboe <axboe@kernel.dk>, kvm@vger.kernel.org, 
 virtualization@lists.linux.dev, netdev@vger.kernel.org
X-Mailer: b4 0.15.2

Treat IOCB_NOWAIT like O_NONBLOCK when reading IOTLB messages, and
don't wait for the device and vq locks when writing one. Set
FMODE_NOWAIT on the device file so io_uring can attempt both inline.

Cc: Stefan Hajnoczi <stefanha@redhat.com>
Cc: Stefano Garzarella <sgarzare@redhat.com>
Cc: Bobby Eshleman <bobbyeshleman@meta.com>
Cc: "Michael S. Tsirkin" <mst@redhat.com>
Cc: Jason Wang <jasowangio@gmail.com>
Cc: "Eugenio Pérez" <eperezma@redhat.com>
Cc: kvm@vger.kernel.org
Cc: virtualization@lists.linux.dev
Cc: netdev@vger.kernel.org
Signed-off-by: Jens Axboe <axboe@kernel.dk>
---
 drivers/vhost/vsock.c | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/drivers/vhost/vsock.c b/drivers/vhost/vsock.c
index 0a8dc5c6ca2c..641fedcfbc54 100644
--- a/drivers/vhost/vsock.c
+++ b/drivers/vhost/vsock.c
@@ -748,6 +748,7 @@ static int vhost_vsock_dev_open(struct inode *inode, struct file *file)
 		       VHOST_VSOCK_WEIGHT, true, NULL);
 
 	file->private_data = vsock;
+	file->f_mode |= FMODE_NOWAIT;
 	skb_queue_head_init(&vsock->send_pkt_queue);
 	vhost_work_init(&vsock->send_pkt_work, vhost_transport_send_pkt_work);
 	return 0;
@@ -995,7 +996,8 @@ static ssize_t vhost_vsock_chr_read_iter(struct kiocb *iocb, struct iov_iter *to
 	struct file *file = iocb->ki_filp;
 	struct vhost_vsock *vsock = file->private_data;
 	struct vhost_dev *dev = &vsock->dev;
-	int noblock = file->f_flags & O_NONBLOCK;
+	int noblock = file->f_flags & O_NONBLOCK ||
+		      iocb->ki_flags & IOCB_NOWAIT;
 
 	return vhost_chr_read_iter(dev, to, noblock);
 }
@@ -1007,7 +1009,7 @@ static ssize_t vhost_vsock_chr_write_iter(struct kiocb *iocb,
 	struct vhost_vsock *vsock = file->private_data;
 	struct vhost_dev *dev = &vsock->dev;
 
-	return vhost_chr_write_iter(dev, from, false);
+	return vhost_chr_write_iter(dev, from, iocb->ki_flags & IOCB_NOWAIT);
 }
 
 static __poll_t vhost_vsock_chr_poll(struct file *file, poll_table *wait)

-- 
2.55.0

