Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796963271;
	b=5UNgc1hJDc8covOl/2ShJNNVhQXZIES/XQ2RsVmplrgh+0wYlNtaY7GTv4fZFyFYBFxw
	 Sm0JgEF9I0RMfEcsHbCbTBTXbWyza3NGKhBsPTXxGDMFt3/x57OB5Tavzvxtm3YzFcL0P
	 dirwKLeLmxmYZ9zqNlq/1wMlzYPnB0proJDYtul9tOqK1X1vDfC14awOEvDuKFk846ax7
	 pH04ZHrcm2urSVMZ/6mibH3PcDG2cy6AMDtnkdv8f4pJwozVy2bW5BebkNExDTx3Gcn43
	 loPOVXJZZqCwg10HJ7GWI1LHpD/42uakE9E6p4C9uxJmKWsICadqxhQutqo/w1iICyg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796963271;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=lkcTgGZBJuRCmwkot9fH6pYJES5mYsXQ/szP/e/FMpQ=;
	b=1lHGEEq4zgRpBN0tUEGqM/qnnLASbVf97GBJ1a2cSkZLsEAMW46+Ubm/tRTglYgFpdyx
	 tvC4whKWw+hI/4JC0mLMotJM56+akhhg8Ksaz25Aa9bnjBQWMwQhvc9Cg47qnUfAIzxXH
	 8W69APlAR7kHTYvq4LwR1Ooz7zRfzXz3Jf4+BgbB4zhgK7d6Uhssd9KHqdQ6CEzS0zpaf
	 qCJEBgty7GFzZ1h8104OGkwaGU85aICore+GEgiaM5agSxoRCInQXwhHMLLn2YxnyF1TV
	 +3N/DW2z7BiawqOMAQF8cyI146AWoEreTYMPe8RRz56DLI3eIsgE1iUQvDGZsyiBCiQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PBjEEPP8;
	arc=none smtp.remote-ip=74.125.82.182
Received: from mail-dy1-f182.google.com (mail-dy1-f182.google.com [74.125.82.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 33BE0606A325
	for <virtualization@lists.linux.dev>; Fri, 11 Dec 2026 04:27:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 33BE0606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PBjEEPP8
Received: by mail-dy1-f182.google.com with SMTP id 5a478bee46e88-3282db206d3so956716eec.0
        for <virtualization@lists.linux.dev>; Thu, 10 Dec 2026 20:27:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796963269; x=1797568069; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=lkcTgGZBJuRCmwkot9fH6pYJES5mYsXQ/szP/e/FMpQ=;
        b=PBjEEPP87GPhgULE2Ap5nTsDck5vI0ULX+SeIU5EfsOKjcv2LO77VjE1WZOYKJMtH5
         I2SCVwDUd9MTOXrBDQu5v3w/QM+pwkvd9Jqtz1KfwZHZpLHAtAxwVgS7MeYQyVV2oM8N
         UGwDS/q2G427Mnvp4T4zrCPhlbZT3UWMV8LEq7ZtQrLldszXYytWePz0bGsmR/O3XdGJ
         24qlA0p3fP7qjsDUhdZptKu8xPnBZV4FHvUdRHbZQfDvB6o7o68VlciPi/uJXHvwiDTf
         FXqhs0fXgHThPPbw4bnD9+JtK3q6QSI9s0nrCtfaFYKpKbUefLvmnAxA6hO21nvV6zsp
         rEPA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796963269; x=1797568069;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=lkcTgGZBJuRCmwkot9fH6pYJES5mYsXQ/szP/e/FMpQ=;
        b=b+A4QwLPdeK226k+9Yed9bSaHfP6rXhDV3zRg3cYrNpFGfqkYoiEzK4XjSwXsPOjrd
         OA1pVgtJAe1mfV4gdreRMK23YQnyCpHjH25Xg/r0Ci+oIQkv7OEtJXADZ7pOXNDjGNWQ
         3RqrSdamx41r7BJxkQf5LTNYBtSZrdfRsyCRkg4UzHHhYaMQJ0wpZafSr7cZyqwLVkQB
         kx+vpBMSu6mLqc5Ljnj5R1aZ6lSy2Uwh3Ecw199IxMrnCWaTwX/GNClP+MYcvoFFn7ca
         0KokuA54le2qAqxEn+CDfeaTtWDY619Ch/Iqv5lEaA0ba3Ch5XrabCgq2/PneS6klMIW
         uVJg==
X-Forwarded-Encrypted: i=1; AL+hErH8m41SF1EpcIsTCtRuniICjk7VH3XClUWdd5wSYocsoe/Sr3WWx9Y0vmwe8YveYldgc+J6mZHT0lTDbWihdw==@lists.linux.dev
X-Gm-Message-State: AB4q+uF40fg2UXNvcfp8oBZt6nRvG0tdEZ/g9pnXaMTq9297ihfSe7Tv
	mBJ8fgdS6n5+sXIfjCrjWTeHm6bZm3DpkhjOGTn1KKHUhO3JDBIaAmlx
X-Gm-Gg: AZFdTZfNo+Rx6IaL5/QumBb6lqGYqQns8Fuw631ozNcWXqDB2MeV7XuAcY91gkuWneL
	w7Y49kjyfIMYFPpIwfsbBfdIJeNqnoZkT9KlmBOs+n4SCdP+kifeSXNNtuf7G5KuuwxEjqexcQv
	TYXTtyvlobL5Nu2zVs4mwVmAN2bMBtSIpoP1MYiDyjne503Xy7XetbLJ8bH/6yBaFxivdHzSHBn
	GY4PAjKOCrQe0APXvGbi0WCvpBVVNc6Iqh5Y89NdKnsEd3OsIt5yZueU4yJoMo/VKrsLrlNtoyQ
	/JkUk79x3QIFOpZL1DvW1Q/KU8priYKGIBELUcLGCY0OaxBC6H4//ScXfpZPZ3sdopytvzmUKI+
	5H9NjUiExCYBi95xxuUVV7ZTUFJxNjP73HRly5GEaa4ZcQdcV9jkcREW6eUZEPNhEVsCtyEnGwp
	pGEw7JpHpyOSvOkjxl8GrurAIZzc5B/GMCFB4sdt2SJ+9DPxfjhjasDTjM4SVIZoWYtWOk26NTQ
	yqh0qsS0Cw+Nc4A4adxiPUMgj2tFJ/+D7f8IeeVbw6ezGfdwxQf4syI6Xzvd36F8InLwG8V2bIE
	25yMt4c14xMs9JR1mnr9wynTVCTrOZN3aMU9MX0/7RM3Eg/HMxQ=
X-Received: by 2002:a05:7300:324d:b0:385:ce95:2e14 with SMTP id 5a478bee46e88-389e3650d49mr1467628eec.30.1796963268472;
        Thu, 10 Dec 2026 20:27:48 -0800 (PST)
Received: from dbg-srv ([111.194.74.218])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389e77670b2sm1814339eec.10.2026.12.10.20.27.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 20:27:48 -0800 (PST)
From: Jia Jia <physicalmtea@gmail.com>
To: "Michael S . Tsirkin" <mst@redhat.com>
Cc: Amit Shah <amit@kernel.org>,
	Arnd Bergmann <arnd@arndb.de>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Rusty Russell <rusty@rustcorp.com.au>,
	virtualization@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2] virtio: console: fix use-after-free after failed restore
Date: Fri, 11 Dec 2026 04:27:21 +0000
Message-ID: <20261211042721.28865-1-physicalmtea@gmail.com>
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

virtcons_freeze() tears down all virtqueues via remove_vqs(), which
deletes the virtqueues and frees portdev->in_vqs and portdev->out_vqs,
but leaves port->in_vq, port->out_vq, portdev->c_ivq, portdev->c_ovq,
portdev->in_vqs, and portdev->out_vqs dangling.

If resume/thaw fails -- either in virtcons_restore() when init_vqs()
fails, or earlier before virtcons_restore() is called -- the device
remains bound with pm_freezing still set and no virtqueues. Subsequent
virtcons_freeze() or virtcons_remove() calls then dereference the freed
virtqueues, double-free in_vqs/out_vqs, or call del_vqs() again. After
tasks thaw, char-device file operations and HVC get_chars() can also reach
the stale queue pointers.

Reuse the existing pm_freezing state to skip repeated teardown in
virtcons_freeze() and remove_vqs() in virtcons_remove(). Clear the
cached queue pointers under their respective locks in remove_vqs() (and
on init_vqs() failure), guard the low-level queue accessors
(get_inbuf(), reclaim_consumed_buffers(), __send_control_msg()), use
portdev->vdev instead of port->out_vq->vdev in port_fops_splice_write(),
and drop the stale BUG_ON(!port->in_vq) in get_chars().

Fixes: 2b8f41d84699 ("virtio: console: Add freeze and restore handlers to support S4")
Signed-off-by: Jia Jia <physicalmtea@gmail.com>
---
Link to v1: https://lore.kernel.org/r/20260416233753.134082-1-physicalmtea@gmail.com

Reproduction note:
The issue was originally observed intermittently during hibernation, but I
have not been able to reproduce it again through the normal runtime path. The
current reproduction uses fault injection to force init_vqs() to fail. This
should therefore be treated as directed validation of the failure path, not
as a natural runtime reproduction.

Changes in v2:
- Rebase onto linux-next, where pm_freezing already guards put_chars()
  and __send_to_port().
- Reuse pm_freezing to short-circuit repeated virtcons_freeze() and skip
  remove_vqs() in virtcons_remove(), avoiding scattered per-vq checks in
  virtcons_freeze() and preventing duplicate del_vqs() calls.
- Drop unnecessary/policy hunks (port_fops_open(), wait_port_writable(),
  fill_readbuf(), control_work_handler()).
- Clear and rebind queue pointers under their respective locks
  (inbuf_lock, outvq_lock, c_ovq_lock) and read portdev->c_ovq inside
  c_ovq_lock.
- Use port->portdev->vdev in port_fops_splice_write() instead of
  dereferencing port->out_vq->vdev.
- Drop BUG_ON(!port->in_vq) in get_chars() so it returns 0 via
  fill_readbuf() instead of hanging up the HVC tty with -EPIPE.

 drivers/char/virtio_console.c | 50 +++++++++++++++++++++++++++++++++++--------
 1 file changed, 41 insertions(+), 9 deletions(-)

diff --git a/drivers/char/virtio_console.c b/drivers/char/virtio_console.c
index 019bcae81af5..7b3974f7df26 100644
--- a/drivers/char/virtio_console.c
+++ b/drivers/char/virtio_console.c
@@ -477,6 +477,8 @@ static struct port_buffer *get_inbuf(struct port *port)
 
 	if (port->inbuf)
 		return port->inbuf;
+	if (!port->in_vq)
+		return NULL;
 
 	buf = virtqueue_get_buf(port->in_vq, &len);
 	if (buf) {
@@ -559,9 +561,12 @@ static ssize_t __send_control_msg(struct ports_device *portdev, u32 port_id,
 	if (!use_multiport(portdev))
 		return 0;
 
-	vq = portdev->c_ovq;
-
 	spin_lock(&portdev->c_ovq_lock);
+	vq = portdev->c_ovq;
+	if (!vq) {
+		spin_unlock(&portdev->c_ovq_lock);
+		return -ENODEV;
+	}
 
 	portdev->cpkt.id = cpu_to_virtio32(portdev->vdev, port_id);
 	portdev->cpkt.event = cpu_to_virtio16(portdev->vdev, event);
@@ -596,8 +601,8 @@ static void reclaim_consumed_buffers(struct port *port)
 	struct port_buffer *buf;
 	unsigned int len;
 
-	if (!port->portdev) {
-		/* Device has been unplugged.  vqs are already gone. */
+	if (!port->portdev || !port->out_vq) {
+		/* Device has been unplugged or vqs are already gone. */
 		return;
 	}
 	while ((buf = virtqueue_get_buf(port->out_vq, &len))) {
@@ -935,6 +940,7 @@ static ssize_t port_fops_splice_write(struct pipe_inode_info *pipe,
 				      size_t len, unsigned int flags)
 {
 	struct port *port = filp->private_data;
+	struct ports_device *portdev = READ_ONCE(port->portdev);
 	struct sg_list sgl;
 	ssize_t ret;
 	struct port_buffer *buf;
@@ -952,7 +958,9 @@ static ssize_t port_fops_splice_write(struct pipe_inode_info *pipe,
 	 * regular pages to dma pages. And alloc_buf and free_buf must
 	 * support allocating and freeing such a list of dma-buffers.
 	 */
-	if (is_rproc_serial(port->out_vq->vdev))
+	if (!portdev)
+		return -ENODEV;
+	if (is_rproc_serial(portdev->vdev))
 		return -EINVAL;
 
 	pipe_lock(pipe);
@@ -1203,9 +1211,6 @@ static ssize_t get_chars(u32 vtermno, u8 *buf, size_t count)
 	if (!port)
 		return -EPIPE;
 
-	/* If we don't have an input queue yet, we can't get input. */
-	BUG_ON(!port->in_vq);
-
 	return fill_readbuf(port, (__force u8 __user *)buf, count, false);
 }
 
@@ -1950,7 +1955,9 @@ static int init_vqs(struct ports_device *portdev)
 
 free:
 	kfree(portdev->out_vqs);
+	portdev->out_vqs = NULL;
 	kfree(portdev->in_vqs);
+	portdev->in_vqs = NULL;
 	kfree(vqs_info);
 	kfree(vqs);
 
@@ -1964,8 +1971,21 @@ static const struct file_operations portdev_fops = {
 static void remove_vqs(struct ports_device *portdev)
 {
 	struct virtqueue *vq;
+	struct port *port;
 	bool multiport = use_multiport(portdev);
 
+	spin_lock_irq(&portdev->ports_lock);
+	list_for_each_entry(port, &portdev->ports, list) {
+		spin_lock(&port->inbuf_lock);
+		port->in_vq = NULL;
+		spin_unlock(&port->inbuf_lock);
+
+		spin_lock(&port->outvq_lock);
+		port->out_vq = NULL;
+		spin_unlock(&port->outvq_lock);
+	}
+	spin_unlock_irq(&portdev->ports_lock);
+
 	virtio_device_for_each_vq(portdev->vdev, vq) {
 		struct port_buffer *buf;
 		unsigned int len;
@@ -1980,6 +2000,7 @@ static void remove_vqs(struct ports_device *portdev)
 				;
 			while (virtqueue_detach_unused_buf(vq))
 				;
+			portdev->c_ovq = NULL;
 			spin_unlock(&portdev->c_ovq_lock);
 		} else {
 			flush_bufs(vq, true);
@@ -1988,9 +2009,12 @@ static void remove_vqs(struct ports_device *portdev)
 		}
 		cond_resched();
 	}
+	portdev->c_ivq = NULL;
 	portdev->vdev->config->del_vqs(portdev->vdev);
 	kfree(portdev->in_vqs);
+	portdev->in_vqs = NULL;
 	kfree(portdev->out_vqs);
+	portdev->out_vqs = NULL;
 }
 
 static void virtcons_remove(struct virtio_device *vdev)
@@ -2032,7 +2056,8 @@ static void virtcons_remove(struct virtio_device *vdev)
 	 * have to just stop using the port, as the vqs are going
 	 * away.
 	 */
-	remove_vqs(portdev);
+	if (!portdev->pm_freezing)
+		remove_vqs(portdev);
 	kfree(portdev);
 }
 
@@ -2191,6 +2216,8 @@ static int virtcons_freeze(struct virtio_device *vdev)
 	unsigned long flags;
 
 	portdev = vdev->priv;
+	if (portdev->pm_freezing)
+		return 0;
 
 	/*
 	 * Block TX paths (put_chars, __send_to_port) before resetting the
@@ -2255,8 +2282,13 @@ static int virtcons_restore(struct virtio_device *vdev)
 	virtio_device_ready(portdev->vdev);
 
 	list_for_each_entry(port, &portdev->ports, list) {
+		spin_lock_irq(&port->inbuf_lock);
 		port->in_vq = portdev->in_vqs[port->id];
+		spin_unlock_irq(&port->inbuf_lock);
+
+		spin_lock_irq(&port->outvq_lock);
 		port->out_vq = portdev->out_vqs[port->id];
+		spin_unlock_irq(&port->outvq_lock);
 
 		fill_queue(port->in_vq, &port->inbuf_lock);
 
-- 
2.34.1
