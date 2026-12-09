Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796841357;
	b=EGEzkkdvspQDJicQu6P/9gmKHuRGbHW89AqZjcchtG/7nMUEboI1jxKAjVDipb2Je5mt
	 4HFnx3b1AQcKjUAcm3nNQ8zk2wUroMy3hZCVA0PENBxLyKp0orv3T8wep5TyJll8zUsJJ
	 rKWgZSdjWYRQ9Bqwp16lMBkpGRYFKwzEb5kyvkkEpVpoZux2/ra7J0MYTexenfhWhtq8T
	 2jEIp5GQN4mrQQhQ0N8ZPcKsC85C+7vMuidqaI3ciTtX+9ky/Pys/DgsC4nWfJrYCXHxi
	 wNHp075+sKDjnu7FFp+56QPtpLm30Pw9Ra1MWaDq3b2Jkut03jG/1yjWtRoZkTIilBQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796841357;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=JJ8Ab0IMLXsS8IMIKeGhJq5QUbiZD/FRANhQFSSPVLM=;
	b=ErENLHt0Eq7PSN45BPM+R9CwzPJ5wNPw4w8QDwQ4oxdGGpdTK9Xcx/RdcCl2m2R5uRWW
	 HKI7SFslx6cfWBWxY8FEtd/itmf3cUuGOvKonqFnw1Nll6iR3VD9d4KC5tGlRhYsRGuIc
	 CNX7//7ajHUzraHjm9bsBg607sbQVjKVXp/rQq7WL2JZOpls+Enzx6MD1D4Nnu0ZyEqe1
	 DjoaHL9Y+vyk/SXO4iY0AQr1dnvuM8tDTVtBpOPJgiBon2NAplJad6DQNgu4tM3pvZOen
	 ywN08IsbUWULL3wfZHx+x3g8xu84C5quBQIWghpuU1Iv1xkHn+GPS5Xq4+5b6WGyKPA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=bj8L+LFo;
	arc=none smtp.remote-ip=209.85.210.51
Received: from mail-ot1-f51.google.com (mail-ot1-f51.google.com [209.85.210.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A6664606A330
	for <virtualization@lists.linux.dev>; Wed,  9 Dec 2026 18:35:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A6664606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=bj8L+LFo
Received: by mail-ot1-f51.google.com with SMTP id 46e09a7af769-85a5455bd3cso670668a34.3
        for <virtualization@lists.linux.dev>; Wed, 09 Dec 2026 10:35:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1796841355; x=1797446155; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=JJ8Ab0IMLXsS8IMIKeGhJq5QUbiZD/FRANhQFSSPVLM=;
        b=bj8L+LFopNlDSxQ6YuWeoeiL9ao11aUAP9okC/xGmbln09AfHT0P0rwtAzXSPsrj7B
         f6y0Emm9w7BeHbM8tJ9aBa3BByn6u+B+yr+4izFpDmj4fBwo+360hWZMzeNig0VKO43V
         5WIg9bIeOERaLwodVUd6tsK6GTWK8D/JFGDT/tkrNuoOeW5sTZHlmaSoOaaPPgQuPNrp
         xBQ5CnL50MHL4sddgI6JixNsUNZAKFWFPtaZz5XwhIlNkUxJZbyc7SMVifrJxD2qE8WC
         h9M571kphlZZjfbws1bTtufdtbCtHpLB+89ISrrNUpTbG/fsUP06/1Vbdch/7TWijAVT
         I22Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796841355; x=1797446155;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=JJ8Ab0IMLXsS8IMIKeGhJq5QUbiZD/FRANhQFSSPVLM=;
        b=2Vsfdd1qNUpeHmWAp55eLvFJDT2aBaxxgC2PLjQVP+ED+pdRGFTKXUyO8a481ZD3RU
         O4PARnCfNdBK1PUGzHpHrb5/0qHVBkvyUUrGV3tbaCOxKWbkw5Vvf62oVYtxG9Uxfi2w
         3MgRAsRCrO5Vjz0fB1k7f94XG7mptSt6YdO1dfUlq6tkKYP66SO3ET7rOT1IEm1DhCrP
         KbqGKXLj/IE2zqiP3yVmYb0pR+LUcBSosxKJ8qSsbLU1WYkgwv9vNzQ6oP88h3aethtP
         LqFQ8fm3YEm3KbA/khoZ4KHU94xsDloysQ0Y+MZnG+eLTm3zjduwphNIQMhGomLEEGCq
         l2fg==
X-Forwarded-Encrypted: i=1; AL+hErEfi0LRIU5y28pcZHBnOoV1H4x2YfaPP5OBnno7tSWKUFotaZA2WNQtfak36YIb/WFTUH78+l3pxD7La3I95w==@lists.linux.dev
X-Gm-Message-State: AB4q+uFx0yxiXmad+1W/Gw0tGYY95TUniHYuxRoRn4JS4MLIrJPwQD2R
	wy+UvgtnmvzC7d3dpFATaRUln8bXpaoEdUiTYe0dq341ug7acmfJcTLQb6NTe07Ob9WSypsZVSu
	WfNbMWKk=
X-Gm-Gg: AZFdTZc74++NuRXAEmpd5++cRjnLoKPSwiiWGuKLvlSBDMyNzroChjUIKks6PIsK8xu
	8imAvMgTfZ6WzHFKAuxVGh0CYMju5JgHilUA/YywIt4UnYiun/TnYojYAkPZgbkWMJY1XwSexVH
	4drPr04/osq3ldmCMYmyFH4gyqqUlCYxBF4k2ohX+YqCs+sABGqn45V9RoH9LqBMZKhcIkn1LIB
	XmjuyJ2en8UM913BqG3C2ghq7QZl/8LMSImumWkrLuvWrIZGgFO4G09jTSETgaRlGkyW5dNV358
	NOEs8umgOl6R8mbY6HEx16fTJ5uaVlYx7G1iTfaatyx6Ermcb0wEQTXST8FHuxzIgdXXiB4j6hf
	NbT0UFXo44dxOHq99bFyXTNWkNrw8YK6gnOSukayV38b2W/jiEAM3w9S8TWslOtnQ2yhBQPK3Ed
	F+OMb57/FpETGgrVnoNQj0UX7bWxEGgaOFLjsphhxQWuIfkwm861cpVxuIgmH+u3LBvLv7QxEAg
	VKAozvDCCBBWmewsj1SdMuFwjfj/c2j05MYuvv1Q9mQVlcUfc5euBhfZ9vMRGZ2wxtYtjjYhoTa
	wvaeZhrrkNTXYU78VJoa9KMiMEwYgIOy5n0pxbr1Yxhnu+WfGIxxv8bi6aRC8PGxdCK2Dqylsex
	BUgZUH1oe/z1QTjDh+erY7DwJ85ysyex3pycVZl6wMq7MlT+agoCZq/DkFMQEF/Ce7PrQ
X-Received: by 2002:a05:6808:6801:b0:57f:4406:a223 with SMTP id 5614622812f47-57f938512f9mr3199615b6e.0.1796841355661;
        Wed, 09 Dec 2026 10:35:55 -0800 (PST)
Received: from [192.168.0.102] ([96.43.243.2])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-57f9609a09bsm2136306b6e.14.2026.12.09.10.35.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 10:35:54 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
Date: Wed, 09 Dec 2026 11:35:50 -0700
Subject: [PATCH v2 2/5] vhost: let an IOTLB message write be done without
 waiting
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
Message-Id: <20261209-nowait-vhost-v2-2-4fdb58124b3c@kernel.dk>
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

Processing an IOTLB message takes dev->mutex and the mutex of every
vq, and a vq mutex is held for as long as the worker handles that vq.
Add a nowait argument to vhost_chr_write_iter(), which uses trylocks
and returns -EAGAIN if any of them is taken. Nothing else in there
waits, the IOTLB update itself is done with a GFP_ATOMIC allocation.

No functional change, all callers pass false. vhost-vdpa has its own
message handler and stays that way.

Cc: "Michael S. Tsirkin" <mst@redhat.com>
Cc: Jason Wang <jasowangio@gmail.com>
Cc: "Eugenio Pérez" <eperezma@redhat.com>
Cc: Stefan Hajnoczi <stefanha@redhat.com>
Cc: Stefano Garzarella <sgarzare@redhat.com>
Cc: kvm@vger.kernel.org
Cc: virtualization@lists.linux.dev
Cc: netdev@vger.kernel.org
Signed-off-by: Jens Axboe <axboe@kernel.dk>
---
 drivers/vhost/net.c   |  2 +-
 drivers/vhost/vdpa.c  |  2 +-
 drivers/vhost/vhost.c | 39 +++++++++++++++++++++++++++++++++------
 drivers/vhost/vhost.h |  2 +-
 drivers/vhost/vsock.c |  2 +-
 5 files changed, 37 insertions(+), 10 deletions(-)

diff --git a/drivers/vhost/net.c b/drivers/vhost/net.c
index 4b325e771645..8612f050185d 100644
--- a/drivers/vhost/net.c
+++ b/drivers/vhost/net.c
@@ -1864,7 +1864,7 @@ static ssize_t vhost_net_chr_write_iter(struct kiocb *iocb,
 	struct vhost_net *n = file->private_data;
 	struct vhost_dev *dev = &n->dev;
 
-	return vhost_chr_write_iter(dev, from);
+	return vhost_chr_write_iter(dev, from, false);
 }
 
 static __poll_t vhost_net_chr_poll(struct file *file, poll_table *wait)
diff --git a/drivers/vhost/vdpa.c b/drivers/vhost/vdpa.c
index c912ac40ca37..6622e30fcb50 100644
--- a/drivers/vhost/vdpa.c
+++ b/drivers/vhost/vdpa.c
@@ -1414,7 +1414,7 @@ static ssize_t vhost_vdpa_chr_write_iter(struct kiocb *iocb,
 	struct vhost_vdpa *v = file->private_data;
 	struct vhost_dev *dev = &v->vdev;
 
-	return vhost_chr_write_iter(dev, from);
+	return vhost_chr_write_iter(dev, from, false);
 }
 
 static int vhost_vdpa_alloc_domain(struct vhost_vdpa *v)
diff --git a/drivers/vhost/vhost.c b/drivers/vhost/vhost.c
index 9f145a9dc7c4..0dc1d42820a1 100644
--- a/drivers/vhost/vhost.c
+++ b/drivers/vhost/vhost.c
@@ -1564,6 +1564,30 @@ static void vhost_dev_unlock_vqs(struct vhost_dev *d)
 		mutex_unlock(&d->vqs[i]->mutex);
 }
 
+/* Lock the device and all vqs, without waiting for any of them if @nowait */
+static int vhost_dev_lock_iotlb(struct vhost_dev *d, bool nowait)
+{
+	int i;
+
+	if (!nowait) {
+		mutex_lock(&d->mutex);
+		vhost_dev_lock_vqs(d);
+		return 0;
+	}
+
+	if (!mutex_trylock(&d->mutex))
+		return -EAGAIN;
+	for (i = 0; i < d->nvqs; i++) {
+		if (mutex_trylock(&d->vqs[i]->mutex))
+			continue;
+		while (i--)
+			mutex_unlock(&d->vqs[i]->mutex);
+		mutex_unlock(&d->mutex);
+		return -EAGAIN;
+	}
+	return 0;
+}
+
 static inline int vhost_get_avail_idx(struct vhost_virtqueue *vq)
 {
 	__virtio16 idx;
@@ -1669,15 +1693,16 @@ static bool umem_access_ok(u64 uaddr, u64 size, int access)
 }
 
 static int vhost_process_iotlb_msg(struct vhost_dev *dev, u32 asid,
-				   struct vhost_iotlb_msg *msg)
+				   struct vhost_iotlb_msg *msg, bool nowait)
 {
 	int ret = 0;
 
 	if (asid != 0)
 		return -EINVAL;
 
-	mutex_lock(&dev->mutex);
-	vhost_dev_lock_vqs(dev);
+	ret = vhost_dev_lock_iotlb(dev, nowait);
+	if (ret)
+		return ret;
 	switch (msg->type) {
 	case VHOST_IOTLB_UPDATE:
 		if (!dev->iotlb) {
@@ -1721,7 +1746,7 @@ static int vhost_process_iotlb_msg(struct vhost_dev *dev, u32 asid,
 	return ret;
 }
 ssize_t vhost_chr_write_iter(struct vhost_dev *dev,
-			     struct iov_iter *from)
+			     struct iov_iter *from, bool nowait)
 {
 	struct vhost_iotlb_msg msg;
 	size_t offset;
@@ -1774,9 +1799,11 @@ ssize_t vhost_chr_write_iter(struct vhost_dev *dev,
 	if (dev->msg_handler)
 		ret = dev->msg_handler(dev, asid, &msg);
 	else
-		ret = vhost_process_iotlb_msg(dev, asid, &msg);
+		ret = vhost_process_iotlb_msg(dev, asid, &msg, nowait);
 	if (ret) {
-		ret = -EFAULT;
+		/* nothing was done if the locks couldn't be had */
+		if (!nowait || ret != -EAGAIN)
+			ret = -EFAULT;
 		goto done;
 	}
 
diff --git a/drivers/vhost/vhost.h b/drivers/vhost/vhost.h
index 5a684ba5e389..2a254f89b4c7 100644
--- a/drivers/vhost/vhost.h
+++ b/drivers/vhost/vhost.h
@@ -280,7 +280,7 @@ __poll_t vhost_chr_poll(struct file *file, struct vhost_dev *dev,
 ssize_t vhost_chr_read_iter(struct vhost_dev *dev, struct iov_iter *to,
 			    int noblock);
 ssize_t vhost_chr_write_iter(struct vhost_dev *dev,
-			     struct iov_iter *from);
+			     struct iov_iter *from, bool nowait);
 void vhost_clear_device_iotlb(struct vhost_dev *d);
 int vhost_init_device_iotlb(struct vhost_dev *d);
 
diff --git a/drivers/vhost/vsock.c b/drivers/vhost/vsock.c
index 88a310390eb0..0a8dc5c6ca2c 100644
--- a/drivers/vhost/vsock.c
+++ b/drivers/vhost/vsock.c
@@ -1007,7 +1007,7 @@ static ssize_t vhost_vsock_chr_write_iter(struct kiocb *iocb,
 	struct vhost_vsock *vsock = file->private_data;
 	struct vhost_dev *dev = &vsock->dev;
 
-	return vhost_chr_write_iter(dev, from);
+	return vhost_chr_write_iter(dev, from, false);
 }
 
 static __poll_t vhost_vsock_chr_poll(struct file *file, poll_table *wait)

-- 
2.55.0

