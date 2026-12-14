Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=93.77.172.68
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797231913;
	b=oTXySaNWoMfBV2BfTMz8E79jCQVrT8C+yBynwTo+IREZw7pH1LX7ACCLzNrB4LJToWDK
	 w6k6CdhnGKxu/eyKdvTwU8Ja0JBfS2PaTERDDRNPoetjn/8kCYi2bqkumt0gF6a1Y72Fw
	 KcscNYMI43YLXjWnX69RK9+xNo5QphTCc5ZPKHd9zJUSvguAx89LYIrQi/e4HpHvIV6+F
	 xn0ca3pKQ9mVMXYyECGl8OVO7LL/KZplz/ggK9Rh/zayrEhQwx0Tz8/RS2Q1mDQDV4kt8
	 pJMYR6UNt5BfQFlk7QbgzyFDVB7Qw0+q+U6JBhEF90+vy4aQTTtsqtParlEMTzYSdow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797231913;
	h=DMARC-Filter:Received:Received:X-Yandex-Fwd:DKIM-Signature:From:To:
	 Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=mLp0Ndc8SP4B+xoi4Vff7zyvRJeqLFzOpuZhaC6d6xM=;
	b=xERJgTyF+8zJJhqSwIHxoaKWYpbcDkghA2n4Vdlb9mLQt0GBF2CeeKOKD6tluoG5ts1Q
	 XQP/rZvCoCgodiA3MT4mR8G1MUeUZU3YDVohNXR1Aqc3pvYeVdm6WPFXxUv56SaMWHm5w
	 wEt33VkiNzczF7uJ2JvqO0H2yBmEQvqvdyY00jJ2GUyuKJuVBqxDwNBrD46rrrvLqw8VW
	 6Wy3YjLhlT7QnbToBn+e22Nyxr0N+xjBy7gSXXjDR4VUBDJJlxxFp/wh1hlUBks5UNUCW
	 K75RtxSQHGyV/CV2I4zPacVbpR/abH0kQu7VG+seXZHzLky3ZUR9vAIwUr7QgtYBIow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=yandex.ru;
	spf=pass smtp.mailfrom=yandex.ru;
	dkim=pass header.d=yandex.ru header.i=@yandex.ru header.a=rsa-sha256 header.s=mail header.b=CSCYJ33J;
	arc=none smtp.remote-ip=93.77.172.68
Received: from forward104e.mail.yandex.net (forward104e.mail.yandex.net [93.77.172.68])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 154C0606A31D
	for <virtualization@lists.linux.dev>; Mon, 14 Dec 2026 07:05:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 154C0606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=yandex.ru
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=yandex.ru
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=yandex.ru header.i=@yandex.ru header.a=rsa-sha256 header.s=mail header.b=CSCYJ33J
Received: from mail-nwsmtp-smtp-production-main-83 (mail-nwsmtp-smtp-production-main-83.yp-c.yandex.net)
	by forward104e.mail.yandex.net (postfix) with ESMTPS id AD3B4C0546;
	Mon, 14 Dec 2026 10:05:03 +0300 (MSK)
Received: by mail-nwsmtp-smtp-production-main-83 with ESMTPSA id 25RpD80cxCg0-NgIsfjS5;
	Mon, 14 Dec 2026 10:05:03 +0300
X-Yandex-Fwd: 1
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yandex.ru; s=mail;
	t=1797231903; bh=mLp0Ndc8SP4B+xoi4Vff7zyvRJeqLFzOpuZhaC6d6xM=;
	h=Message-ID:Date:Cc:Subject:To:From;
	b=CSCYJ33JPhvRs3YPCuJ1YTh/E/IEu1dKZSzMqqeOTbv3UlW9g0B5/UpgaYrq1GxaA
	 3uHh1T9cAaBWNDgHtDRw/eIVKANDRLIIe0/aPywW/KEwvb1Nd/PllPYWJulJtkUJAy
	 XX7tWMSkDF4SFZoK5xlguihVxE7aYHm7fpwDKP0A=
Authentication-Results: mail-nwsmtp-smtp-production-main-83; dkim=pass header.i=@yandex.ru
From: Dmitry Antipov <dmantipov@yandex.ru>
To: =?UTF-8?q?Eugenio=20P=C3=A9rez?= <eperezma@redhat.com>,
	"Michael S . Tsirkin" <mst@redhat.com>,
	Jason Wang <jasowangio@gmail.com>
Cc: virtualization@lists.linux.dev,
	Dmitry Antipov <dmantipov@yandex.ru>
Subject: [PATCH] vduse: prefer mem_is_zero() over custom helper
Date: Mon, 14 Dec 2026 10:04:55 +0300
Message-ID: <20261214070455.1471287-1-dmantipov@yandex.ru>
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
 drivers/vdpa/vdpa_user/vduse_dev.c | 26 ++++++++------------------
 1 file changed, 8 insertions(+), 18 deletions(-)

diff --git a/drivers/vdpa/vdpa_user/vduse_dev.c b/drivers/vdpa/vdpa_user/vduse_dev.c
index f953353b50b4..b78f352ed40e 100644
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
+	if (!mem_is_zero((const char *)resp.reserved, sizeof(resp.reserved)))
 		return -EINVAL;
 
 	spin_lock(&dev->msg_lock);
@@ -1513,7 +1503,7 @@ static long vduse_dev_ioctl(struct file *file, unsigned int cmd,
 			break;
 
 		ret = -EINVAL;
-		if (!is_mem_zero((const char *)entry.reserved,
+		if (!mem_is_zero((const char *)entry.reserved,
 				 sizeof(entry.reserved)))
 			break;
 
@@ -1591,7 +1581,7 @@ static long vduse_dev_ioctl(struct file *file, unsigned int cmd,
 		}
 
 		if (config.reserved1 ||
-		    !is_mem_zero((const char *)config.reserved2,
+		    !mem_is_zero((const char *)config.reserved2,
 				 sizeof(config.reserved2)))
 			break;
 
@@ -1687,7 +1677,7 @@ static long vduse_dev_ioctl(struct file *file, unsigned int cmd,
 			break;
 
 		ret = -EINVAL;
-		if (!is_mem_zero((const char *)umem.reserved,
+		if (!mem_is_zero((const char *)umem.reserved,
 				 sizeof(umem.reserved)) ||
 		    (dev->api_version < VDUSE_API_VERSION_1 &&
 		     umem.asid != 0) || umem.asid >= dev->nas)
@@ -1709,7 +1699,7 @@ static long vduse_dev_ioctl(struct file *file, unsigned int cmd,
 			break;
 
 		ret = -EINVAL;
-		if (!is_mem_zero((const char *)umem.reserved,
+		if (!mem_is_zero((const char *)umem.reserved,
 				 sizeof(umem.reserved)) ||
 		    (dev->api_version < VDUSE_API_VERSION_1 &&
 		     umem.asid != 0) ||
@@ -1731,7 +1721,7 @@ static long vduse_dev_ioctl(struct file *file, unsigned int cmd,
 		if (copy_from_user(&info, argp, sizeof(info)))
 			break;
 
-		if (!is_mem_zero((const char *)info.reserved,
+		if (!mem_is_zero((const char *)info.reserved,
 				 sizeof(info.reserved)))
 			break;
 
@@ -2210,7 +2200,7 @@ static bool features_is_valid(struct vduse_dev_config *config)
 static bool vduse_validate_config(struct vduse_dev_config *config,
 				  u64 api_version)
 {
-	if (!is_mem_zero((const char *)config->reserved,
+	if (!mem_is_zero((const char *)config->reserved,
 			 sizeof(config->reserved)))
 		return false;
 
-- 
2.56.1

