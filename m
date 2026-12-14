Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=51.250.124.97
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797234376;
	b=evuguH33lPlwQ5EWeLsQANKcxFJbZY4GLznIkMslXuKS9ZIuTEVMwJiku/cG5UHiS3mV
	 jfdq2hvkiJ7KmxGJIMhRWc9V9mxj29V/47LCYvxqiaYV1AVGOxMPX5TOHgmv8tyqNy8tk
	 NobrSa6EpZgCg4zIRnCkbiMjLqWy671W/MXRZvJjnVFQx2415ifbnsu6rsvc8SgJ1djLL
	 wZiYQVvhjgpS/0od/HpPVWUqOYuo8aFHsMTLf5o557Q8oL7MSLmLpfZbAO6cqCEy3K0PF
	 cWRjfkBmAKVFjvn/DTKJKBAquX91Y4geqXEeneaqCK4vRIFduGEpeTpgNr9A8MQZ09w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797234376;
	h=DMARC-Filter:Received:Received:X-Yandex-Fwd:DKIM-Signature:From:To:
	 Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=kPt24DuWYuLX9w5E/zJnCvDlXyx99NWBYo965wJ7/i4=;
	b=MEGNdV7dS8voD+NpMginf63X639ifiAmEdr2iVMpdtgk60QJFJUGmqv8OFU54fInHiLO
	 Ub7yZS7eydBO3sUVqlJvceZqc2DU+a2KXKY9JqK7cqQdZ7iynwUqNtqofsDX2m6DQad8B
	 YqCyxvLSwR6ABWDg0aYvusLwsgEzr3F72Rws0uNWqMHaCRIICYqGcYOrp+GSKgaDWPTSX
	 IRWePuiTcEV6siwo/6HAS2VnEb8IUKnfOsSdsdIR2nAMGDf181AfzZSxnpkI/6vSGZaW2
	 BsFatGrHsbg6WdBvWjWSvpQz26nVpeWdReZx3c5iTesD+UxKwc6fs9j12tDeEArRYZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=yandex.ru;
	spf=pass smtp.mailfrom=yandex.ru;
	dkim=pass header.d=yandex.ru header.i=@yandex.ru header.a=rsa-sha256 header.s=mail header.b=Yn67KaGK;
	arc=none smtp.remote-ip=51.250.124.97
Received: from forward101a.mail.yandex.net (forward101a.mail.yandex.net [51.250.124.97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BB381606A31D
	for <virtualization@lists.linux.dev>; Mon, 14 Dec 2026 07:46:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BB381606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=yandex.ru
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=yandex.ru
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=yandex.ru header.i=@yandex.ru header.a=rsa-sha256 header.s=mail header.b=Yn67KaGK
Received: from mail-nwsmtp-smtp-production-main-94 (mail-nwsmtp-smtp-production-main-94.yp-c.yandex.net)
	by forward101a.mail.yandex.net (postfix) with ESMTPS id 221D180CDE;
	Mon, 14 Dec 2026 10:46:06 +0300 (MSK)
Received: by mail-nwsmtp-smtp-production-main-94 with ESMTPSA id 5kRQtW0ldGk0-48woVMfo;
	Mon, 14 Dec 2026 10:46:05 +0300
X-Yandex-Fwd: 1
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yandex.ru; s=mail;
	t=1797234365; bh=kPt24DuWYuLX9w5E/zJnCvDlXyx99NWBYo965wJ7/i4=;
	h=Message-ID:Date:Cc:Subject:To:From;
	b=Yn67KaGKyeebumBPOlfhtFS2VEEO4/MD1xwY9p3dWohJLR9TxFpE9CNYoGIu2n74Y
	 VlVzadSAoFvfn89wV6gHWVKQVoUbojhIewjM3VRjKc862tngmQhMdztydBKCPA2vX3
	 MIszJNja4dsrLW4G1/lmdTJ+rR9O7mR1BewZyhRM=
Authentication-Results: mail-nwsmtp-smtp-production-main-94; dkim=pass header.i=@yandex.ru
From: Dmitry Antipov <dmantipov@yandex.ru>
To: =?UTF-8?q?Eugenio=20P=C3=A9rez?= <eperezma@redhat.com>,
	"Michael S . Tsirkin" <mst@redhat.com>,
	Jason Wang <jasowangio@gmail.com>
Cc: virtualization@lists.linux.dev,
	Dmitry Antipov <dmantipov@yandex.ru>
Subject: [PATCH v2] vduse: prefer mem_is_zero() over custom helper
Date: Mon, 14 Dec 2026 10:46:04 +0300
Message-ID: <20261214074604.1564987-1-dmantipov@yandex.ru>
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

Prefer the convenient mem_is_zero() over custom is_mem_zero() helper.

Signed-off-by: Dmitry Antipov <dmantipov@yandex.ru>
---
v2: drop redundant 'const char *' casts (Sashiko)
---
 drivers/vdpa/vdpa_user/vduse_dev.c | 32 ++++++++----------------------
 1 file changed, 8 insertions(+), 24 deletions(-)

diff --git a/drivers/vdpa/vdpa_user/vduse_dev.c b/drivers/vdpa/vdpa_user/vduse_dev.c
index f953353b50b4..3346c7ff6ca0 100644
--- a/drivers/vdpa/vdpa_user/vduse_dev.c
+++ b/drivers/vdpa/vdpa_user/vduse_dev.c
@@ -26,6 +26,7 @@
 #include <linux/vdpa.h>
 #include <linux/nospec.h>
 #include <linux/virtio.h>
+#include <linux/string.h>
 #include <linux/vmalloc.h>
 #include <linux/sched/mm.h>
 #include <uapi/linux/vduse.h>
@@ -431,17 +432,6 @@ static ssize_t vduse_dev_read_iter(struct kiocb *iocb, struct iov_iter *to)
 	return ret;
 }
 
-static bool is_mem_zero(const char *ptr, int size)
-{
-	int i;
-
-	for (i = 0; i < size; i++) {
-		if (ptr[i])
-			return false;
-	}
-	return true;
-}
-
 static ssize_t vduse_dev_write_iter(struct kiocb *iocb, struct iov_iter *from)
 {
 	struct file *file = iocb->ki_filp;
@@ -454,7 +444,7 @@ static ssize_t vduse_dev_write_iter(struct kiocb *iocb, struct iov_iter *from)
 	if (ret != sizeof(resp))
 		return -EINVAL;
 
-	if (!is_mem_zero((const char *)resp.reserved, sizeof(resp.reserved)))
+	if (!mem_is_zero(resp.reserved, sizeof(resp.reserved)))
 		return -EINVAL;
 
 	spin_lock(&dev->msg_lock);
@@ -1513,8 +1503,7 @@ static long vduse_dev_ioctl(struct file *file, unsigned int cmd,
 			break;
 
 		ret = -EINVAL;
-		if (!is_mem_zero((const char *)entry.reserved,
-				 sizeof(entry.reserved)))
+		if (!mem_is_zero(entry.reserved, sizeof(entry.reserved)))
 			break;
 
 		ret = vduse_dev_iotlb_entry(dev, &entry, &f, NULL);
@@ -1591,8 +1580,7 @@ static long vduse_dev_ioctl(struct file *file, unsigned int cmd,
 		}
 
 		if (config.reserved1 ||
-		    !is_mem_zero((const char *)config.reserved2,
-				 sizeof(config.reserved2)))
+		    !mem_is_zero(config.reserved2, sizeof(config.reserved2)))
 			break;
 
 		index = array_index_nospec(config.index, dev->vq_num);
@@ -1687,8 +1675,7 @@ static long vduse_dev_ioctl(struct file *file, unsigned int cmd,
 			break;
 
 		ret = -EINVAL;
-		if (!is_mem_zero((const char *)umem.reserved,
-				 sizeof(umem.reserved)) ||
+		if (!mem_is_zero(umem.reserved, sizeof(umem.reserved)) ||
 		    (dev->api_version < VDUSE_API_VERSION_1 &&
 		     umem.asid != 0) || umem.asid >= dev->nas)
 			break;
@@ -1709,8 +1696,7 @@ static long vduse_dev_ioctl(struct file *file, unsigned int cmd,
 			break;
 
 		ret = -EINVAL;
-		if (!is_mem_zero((const char *)umem.reserved,
-				 sizeof(umem.reserved)) ||
+		if (!mem_is_zero(umem.reserved, sizeof(umem.reserved)) ||
 		    (dev->api_version < VDUSE_API_VERSION_1 &&
 		     umem.asid != 0) ||
 		     umem.asid >= dev->nas)
@@ -1731,8 +1717,7 @@ static long vduse_dev_ioctl(struct file *file, unsigned int cmd,
 		if (copy_from_user(&info, argp, sizeof(info)))
 			break;
 
-		if (!is_mem_zero((const char *)info.reserved,
-				 sizeof(info.reserved)))
+		if (!mem_is_zero(info.reserved, sizeof(info.reserved)))
 			break;
 
 		if (dev->api_version < VDUSE_API_VERSION_1) {
@@ -2210,8 +2195,7 @@ static bool features_is_valid(struct vduse_dev_config *config)
 static bool vduse_validate_config(struct vduse_dev_config *config,
 				  u64 api_version)
 {
-	if (!is_mem_zero((const char *)config->reserved,
-			 sizeof(config->reserved)))
+	if (!mem_is_zero(config->reserved, sizeof(config->reserved)))
 		return false;
 
 	if (api_version < VDUSE_API_VERSION_1 &&
-- 
2.56.1

