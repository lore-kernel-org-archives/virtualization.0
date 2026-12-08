Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796773453;
	b=J/0mVn+RcWygQhJi/IFRB5ZJ8qixbmLCqD0dMY/LlXnvqM5IyaW+M6KAx5Kean4aurdW
	 wNJNr/Hm/8NXbwYGEL/UYuEVL3+LufVRhIHwlrDmkxmi2gtqd1RAN0yPcDMeh6xxs6UkL
	 C30jzfng4An+QJjXWaP95dKc2sagKnl9RjlDf+hqjx6MhdHY6abzefXAQ7Ewag61Jz4AZ
	 EF+wP8KxUKWqYX7VsvCzgcge+00AGpYABhTorym07mW2+soylkcjaIBcFjnMk36eZmRDF
	 JOL3pKnJySyf/eL8j/j4TKRoCqmCdRrCzCekhxJhYRKASOrx2JqKpTPwM8KARORNRDw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796773453;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:Mime-Version:
	 X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=mMx5CHpkJEDhGqh0XoAaP7jCT8qaNjXPWDtCOpp1XcM=;
	b=J2PQF1xbFutSMBkaemnjv42H7PQuR2SSoV0hbNeUDGujmMLwaf9NRAtOoT3McB6E7H6A
	 HdW8/FkD5qnNHI0Gw9q8wjg2TnEzMoUiBmoKRX+i1/T9wBbvs83rLggbKYxHe8zQn9Y/Z
	 +YwT+KGYt6RQTGnCLop8Ou5tmF98lrvpq1YOqAjpb64aSO2Xdwiq0oXaluXX/SRENMTmY
	 wzKudWsvvjUlSsxwON/nU8u+WrgHQyoY/w42KuDnqLh/Mx9fBfXLwjfRb+Hq8mcMAyJ8Y
	 5hT81rC0IMbAk0nZjvbFd/ehmBhlQogAC7b2wXRskat2uzV7YeXPrAwfQjAZ8KiojlA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--elkin.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=jza7rO6x;
	arc=none smtp.remote-ip=74.125.82.197
Received: from mail-dy1-f197.google.com (mail-dy1-f197.google.com [74.125.82.197])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5C6AC606A333
	for <virtualization@lists.linux.dev>; Tue,  8 Dec 2026 23:44:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5C6AC606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--elkin.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=jza7rO6x
Received: by mail-dy1-f197.google.com with SMTP id 5a478bee46e88-382af5cfc58so914125eec.0
        for <virtualization@lists.linux.dev>; Tue, 08 Dec 2026 15:44:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796773452; x=1797378252; darn=lists.linux.dev;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=mMx5CHpkJEDhGqh0XoAaP7jCT8qaNjXPWDtCOpp1XcM=;
        b=jza7rO6xfSP2ii4HDJ9bUOi3Q5Vj50eiNSPUIaNpZC3SmxKHfpoZLsFuHm+w/18j+s
         /zfr3y7rftnEuR7skzk9p4jk2mAZaa7kcHv6DJ0/J5hw+fAvLIMdVY8RKcMQRVf9h62q
         kj4f7WhFicbuywmvLXasJjbhcYeu3OI3FGGVZW0zaEtaz5gZStMMB9d/XqrlpzRngc/S
         /9nqfKU106SS+0n07ohqB6x3c+aaGEnAlTgIWuAgcMYq0svfW6kEmW4JVFjsPxNriIVO
         HR/dGR7G6x7b9Hlxsxuiub0LQJuSpviq6TEJ3d8HGR6WQjF5JWiQmGMaUFZuZfKk2DfK
         Yobg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796773452; x=1797378252;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=mMx5CHpkJEDhGqh0XoAaP7jCT8qaNjXPWDtCOpp1XcM=;
        b=iBQM6KeHDbPSSt4ImQN3oYX2c15zJbIXgZ0FdS2lJqMkYOdwk9sVDfgcQPehbLT4fi
         YCBvheOAot7VInnuQ7ipEdTkt9e7l8/t/IRoPQJLBcojuiZqBxLK5Z304NaVhkZmbmfc
         fe4PvMvg1C0W2229ul4f8M9ov5t3aZU1y68iJh36vSjQMJ24qG2Z3vbHcQ+sVi2ph3JO
         tduqeMFRaVFZ5nNoeiCAj1YSQ1hzOWPgTelHyctoid8ojSo5e+FhitV50whjHTVaMpVp
         DMzKcTA0H8lrZonMjIrRavknE/hnI2XVWpkBZNnKcR1g1aR7keJS56p79/4qkwTmBies
         B9nw==
X-Forwarded-Encrypted: i=1; AL+hErEGzhnjnyCRxCu9fvO8/x9JDkvnGsPCpYm1FPR5dnQo4M12bh0jZRjJMaw2aXU+PTxYzZDUTvPZX32C14ugEg==@lists.linux.dev
X-Gm-Message-State: AB4q+uFAvc3QRJ9M/3X8yZsdnFSyk0SUrnuosWagecBjIU/lj8GzzoKp
	YIyVi2l+yMzzZxPl1dQkllGWBA0YQWsHevhFstEt6mhbjGPlaTz1o+EdTDOMrRr1RdaEYYc2E8V
	ozw==
X-Received: from dybgx3.prod.google.com ([2002:a05:7301:2403:b0:386:a9a2:8073])
 (user=elkin job=prod-delivery.src-stubby-dispatcher) by 2002:a05:7301:6191:10b0:385:774:fb23
 with SMTP id 5a478bee46e88-389bc4fc55bmr799732eec.6.1796773452089; Tue, 08
 Dec 2026 15:44:12 -0800 (PST)
Date: Tue,  8 Dec 2026 23:44:08 +0000
X-Mailing-List: virtualization@lists.linux.dev
List-Id: <virtualization.lists.linux.dev>
List-Post: <mailto:virtualization@lists.linux.dev>
List-Help: <mailto:virtualization+help@lists.linux.dev>
List-Subscribe: <mailto:virtualization+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:virtualization+unsubscribe@lists.linux.dev>
List-Owner: <mailto:virtualization+owner@lists.linux.dev>
Precedence: list
Mime-Version: 1.0
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261208234408.1910503-1-elkin@google.com>
Subject: [PATCH] virtio_pci: clear vqs[] on error in vp_find_vqs_{msix,intx}()
From: Elkin Cruz <elkin@google.com>
To: "Michael S. Tsirkin" <mst@redhat.com>, Jason Wang <jasowangio@gmail.com>, 
	"=?UTF-8?q?Eugenio=20P=C3=A9rez?=" <eperezma@redhat.com>
Cc: Xuan Zhuo <xuanzhuo@linux.alibaba.com>, virtualization@lists.linux.dev, 
	llvm@lists.linux.dev, irogers@google.com, linux-kernel@vger.kernel.org, 
	Elkin Cruz <elkin@google.com>, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

vp_find_vqs_msix() and vp_find_vqs_intx() write the return value of
vp_find_one_vq_msix() and vp_setup_vq() directly into caller-supplied
vqs[i], and on failure call vp_del_vqs(vdev) without clearing either the
ERR_PTR() stored in vqs[i] or the freed struct virtqueue pointers in
vqs[0..i-1].

Virtio drivers that tear down virtqueues across freeze/restore (such as
virtio_can in drivers/net/can/virtio_can.c, or virtio_transport prior
to commit 2a24ba1694f1 ("vsock/virtio: clear vqs[] to avoid a UAF on a
failed PM restore")) clear their vqs[] array on freeze and re-populate
it via virtio_find_vqs() on restore. If vp_find_vqs() fails during
virtio_can_restore() while the device remains bound, a subsequent
virtio_can_remove() or freeze calls virtio_can_del_vq(), which bypasses
if (!vq) return and passes the ERR_PTR() or dangling virtqueue pointers
into virtqueue_detach_unused_buf().

Stage each virtqueue pointer in a local variable before storing it into
vqs[i], and clear all populated vqs[0..i-1] slots to NULL after
vp_del_vqs() on the error unwind paths.

Fixes: d2a7ddda9ffb ("virtio: find_vqs/del_vqs virtio operations")
Cc: stable@vger.kernel.org
Signed-off-by: Elkin Cruz <elkin@google.com>
---

I am trying out new Clang static analysis checks for kernel bug
classes, and they flagged this code as possibly buggy. The findings
were triaged/fixed and commit descriptions were drafted with help of AI,
then checked against linux-next (not runtime-tested on hardware).

Thanks,
Elkin

 drivers/virtio/virtio_pci_common.c | 33 ++++++++++++++++++------------
 1 file changed, 20 insertions(+), 13 deletions(-)

diff --git a/drivers/virtio/virtio_pci_common.c b/drivers/virtio/virtio_pci_common.c
index 79d3395f3705..fb68c7cb7477 100644
--- a/drivers/virtio/virtio_pci_common.c
+++ b/drivers/virtio/virtio_pci_common.c
@@ -387,7 +387,7 @@ static int vp_find_vqs_msix(struct virtio_device *vdev, unsigned int nvqs,
 	struct virtio_pci_device *vp_dev = to_vp_device(vdev);
 	struct virtio_pci_admin_vq *avq = &vp_dev->admin_vq;
 	struct virtqueue_info *vqi;
-	int i, err, nvectors, allocated_vectors, queue_idx = 0;
+	int i = 0, err, nvectors, allocated_vectors, queue_idx = 0;
 	struct virtqueue *vq;
 	bool per_vq_vectors;
 	u16 avq_num = 0;
@@ -419,6 +419,7 @@ static int vp_find_vqs_msix(struct virtio_device *vdev, unsigned int nvqs,
 		nvectors = 2;
 	}
 
+	i = 0;
 	err = vp_request_msix_vectors(vdev, nvectors, per_vq_vectors, desc);
 	if (err)
 		goto error_find;
@@ -431,15 +432,16 @@ static int vp_find_vqs_msix(struct virtio_device *vdev, unsigned int nvqs,
 			vqs[i] = NULL;
 			continue;
 		}
-		vqs[i] = vp_find_one_vq_msix(vdev, queue_idx, vqi->callback,
-					     vqi->name, vqi->ctx, false,
-					     &allocated_vectors, vector_policy,
-					     &vp_dev->vqs[queue_idx]);
+		vq = vp_find_one_vq_msix(vdev, queue_idx, vqi->callback,
+					 vqi->name, vqi->ctx, false,
+					 &allocated_vectors, vector_policy,
+					 &vp_dev->vqs[queue_idx]);
 		queue_idx++;
-		if (IS_ERR(vqs[i])) {
-			err = PTR_ERR(vqs[i]);
+		if (IS_ERR(vq)) {
+			err = PTR_ERR(vq);
 			goto error_find;
 		}
+		vqs[i] = vq;
 	}
 
 	if (!avq_num)
@@ -457,6 +459,8 @@ static int vp_find_vqs_msix(struct virtio_device *vdev, unsigned int nvqs,
 
 error_find:
 	vp_del_vqs(vdev);
+	while (--i >= 0)
+		vqs[i] = NULL;
 	return err;
 }
 
@@ -466,7 +470,7 @@ static int vp_find_vqs_intx(struct virtio_device *vdev, unsigned int nvqs,
 {
 	struct virtio_pci_device *vp_dev = to_vp_device(vdev);
 	struct virtio_pci_admin_vq *avq = &vp_dev->admin_vq;
-	int i, err, queue_idx = 0;
+	int i = 0, err, queue_idx = 0;
 	struct virtqueue *vq;
 	u16 avq_num = 0;
 
@@ -494,14 +498,15 @@ static int vp_find_vqs_intx(struct virtio_device *vdev, unsigned int nvqs,
 			vqs[i] = NULL;
 			continue;
 		}
-		vqs[i] = vp_setup_vq(vdev, queue_idx, vqi->callback,
-				     vqi->name, vqi->ctx,
-				     VIRTIO_MSI_NO_VECTOR, &vp_dev->vqs[queue_idx]);
+		vq = vp_setup_vq(vdev, queue_idx, vqi->callback,
+				 vqi->name, vqi->ctx,
+				 VIRTIO_MSI_NO_VECTOR, &vp_dev->vqs[queue_idx]);
 		queue_idx++;
-		if (IS_ERR(vqs[i])) {
-			err = PTR_ERR(vqs[i]);
+		if (IS_ERR(vq)) {
+			err = PTR_ERR(vq);
 			goto out_del_vqs;
 		}
+		vqs[i] = vq;
 	}
 
 	if (!avq_num)
@@ -518,6 +523,8 @@ static int vp_find_vqs_intx(struct virtio_device *vdev, unsigned int nvqs,
 	return 0;
 out_del_vqs:
 	vp_del_vqs(vdev);
+	while (--i >= 0)
+		vqs[i] = NULL;
 	return err;
 }
 
-- 
2.56.1.987.g2ec0ab4260-goog

