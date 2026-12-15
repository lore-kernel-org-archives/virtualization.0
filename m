Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=111.22.67.137
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797303864;
	b=NxKHdnP31m91I/DvbiDqiRmY/kjQadv6C0WHYKtNdFz1FoPkNuppNIQI07NNJ+WMmB68
	 nmCDM16cMKtao0ryi2q/D80hrWZ5DBNqnd8v0DeD4L7N9xLu2V43UBdRCOwzVXf7KkNts
	 vESn9N6GFk/DLl/Euq6whvPuakC85dbmzt9/di6JvtC4He9N2zU/W6cLn0snLPLqPAa7F
	 vY+v6SONfVRZ7sFIcCQtkCXZSC25d8D/Fxv75cbAAFtjIpYiiw/tMwx5+XyHp+R2g17AG
	 mlnb+frj5C7QJmPKxRB7wUnwExvOKaxLSEusD/yoma+kAUWD1SWoFBOerSBnp4WHDHQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797303864;
	h=DMARC-Filter:DKIM-Signature:X-RM-TagInfo:X-RM-SPAM-FLAG:Received:
	 X-RM-TRANSID:X-RM-TagInfo:X-RM-SPAM-FLAG:Received:X-RM-TRANSID:From:
	 To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=aMcSBXA1LMp82FMfGdFX/NZtvtIpbf1LbjXDC4Vnw6E=;
	b=vrw+BK0QYS0C755qYDZquNd00ZwohW2eMLWutMsWikP3r5h9CotJU7PvcMwJopdlnM3v
	 3BmL8LgtCo1mDYgUX7iDs9kMmxp55WSq9X2QOL95dxBEcoHC20sXmT+y39LPljnE5R8ht
	 u0Tt2glVPm1N20lzw3Ii1rcbivVHSGzfVD8IA1oKv/nLDdffpNawGYuL2DDC/TfrbhZUI
	 suFpGq5EX+pJjkbKU4ZI3rwu476vz5rsUl9V9xr96ZoE3KgAGi1K1+iOCVi9YcbfjDiAf
	 euSaCAWDKHN4D9D+ha/h+wYdnlH50xHbUMnFe+wD5Z3ynHOxLDTdq1yBdmFKFXKTGIQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cmss.chinamobile.com;
	spf=pass smtp.mailfrom=cmss.chinamobile.com;
	dkim=pass header.d=cmss.chinamobile.com header.i=@cmss.chinamobile.com header.a=rsa-sha256 header.s=default header.b="Ga/XcljC";
	arc=none smtp.remote-ip=111.22.67.137
Received: from cmccmta4.chinamobile.com (cmccmta4.chinamobile.com [111.22.67.137])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id E9B51606A31D
	for <virtualization@lists.linux.dev>; Tue, 15 Dec 2026 03:04:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E9B51606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=cmss.chinamobile.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cmss.chinamobile.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=cmss.chinamobile.com header.i=@cmss.chinamobile.com header.a=rsa-sha256 header.s=default header.b=Ga/XcljC
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=cmss.chinamobile.com; s=default; l=0;
	h=from:subject:message-id:to:cc:mime-version;
	bh=47DEQpj8HBSa+/TImW+5JCeuQeRkm5NMpJWZG3hSuFU=;
	b=Ga/XcljCLUztY7QinLZIQp0JGBS4fViyPviipoldO9qEx3q0QoV4iw6MxbkFEtFGVtWI2+axro4hP
	 e7bb0hFREMjP99JVjAjabLOBc8vevuFLkQfMgbDqfSZXUEJUrKOEoNOSadLmPDN+BkSGOGsTisCdRV
	 P+5Nw0M1cIUjKVHE=
X-RM-TagInfo: emlType=0                                       
X-RM-SPAM-FLAG:00000000
Received:from spf.mail.chinamobile.com (unknown[10.188.0.87])
	by rmmx-syy-dmz-app04-12004 (RichMail) with SMTP id 2ee46b20ae35707-a2c9c;
	Tue, 15 Dec 2026 11:04:21 +0800 (CST)
X-RM-TRANSID:2ee46b20ae35707-a2c9c
X-RM-TagInfo: emlType=0                                       
X-RM-SPAM-FLAG:00000000
Received:from desktop-c950f82eaac8410e-20260515094303939 (unknown[10.55.1.71])
	by rmsmtp-syy-appsvr10-12010 (RichMail) with SMTP id 2eea6b20ae33cb2-423dc;
	Tue, 15 Dec 2026 11:04:21 +0800 (CST)
X-RM-TRANSID:2eea6b20ae33cb2-423dc
From: Mingbing Zhai <zhaimingbing@cmss.chinamobile.com>
To: Amit Shah <amit@kernel.org>
Cc: Mingbing Zhai <zhaimingbing@cmss.chinamobile.com>,
	"Michael S. Tsirkin" <mst@redhat.com>,
	Arnd Bergmann <arnd@arndb.de>,
	"Greg Kroah-Hartman" <gregkh@linuxfoundation.org>,
	Rusty Russell <rusty@rustcorp.com.au>,
	"Jiaming Fan" <fan.jiaming@hotmail.com>,
	virtualization@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH v3] virtio_console: treat the ports as unplugged after a
Date: Tue, 15 Dec 2026 11:04:06 +0800
Message-ID: <20261215030407.370-1-zhaimingbing@cmss.chinamobile.com>
X-Mailer: git-send-email 2.53.0.windows.1
In-Reply-To: <20261214023313.477-1-zhaimingbing@cmss.chinamobile.com>
References: <20261214023313.477-1-zhaimingbing@cmss.chinamobile.com>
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

virtcons_freeze() frees the virtqueues, but the ports keep their
in_vq/out_vq pointers.  If virtcons_restore() then fails in
init_vqs(), the driver stays bound and those pointers dangle.

Mark the ports unplugged in the restore error path, like unplug_port()
does: the buffer paths already bail out on !port->portdev.  Plug them
back in on a later successful restore, make remove_vqs() idempotent,
skip the freeze() teardown when it has already run, and guard the paths
that dereference port->portdev unconditionally (unplug_port(),
resize_console(), splice_write -- the latter even on a plain unplug).

Fixes: 2b8f41d84699 ("virtio: console: Add freeze and restore handlers to support S4")
Cc: stable@vger.kernel.org
Signed-off-by: Mingbing Zhai <zhaimingbing@cmss.chinamobile.com>
---
The bot review of v2 found the holes this closes: unplug_port() and
resize_console() dereference port->portdev unconditionally, and a
later successful restore never plugged the ports back in (in_intr()
NULL deref).  The unplugged store is now WRITE_ONCE, to match the
READ_ONCE in __send_to_port().

 drivers/char/virtio_console.c | 29 +++++++++++++++++++++++++----
 1 file changed, 25 insertions(+), 4 deletions(-)

diff --git a/drivers/char/virtio_console.c b/drivers/char/virtio_console.c
index 69046ae583ba..9cc7dd98165b 100644
--- a/drivers/char/virtio_console.c
+++ b/drivers/char/virtio_console.c
@@ -935,6 +935,9 @@ static ssize_t port_fops_splice_write(struct pipe_inode_info *pipe,
 	};
 	unsigned int occupancy;
 
+	if (!port->portdev)
+		return -ENODEV;
+
 	/*
 	 * Rproc_serial does not yet support splice. To support splice
 	 * pipe_to_sg() must allocate dma-buffers and copy content from
@@ -1205,6 +1208,8 @@ static void resize_console(struct port *port)
 	/* The port could have been hot-unplugged */
 	if (!port || !is_console_port(port))
 		return;
+	if (!port->portdev)
+		return;
 
 	vdev = port->portdev->vdev;
 
@@ -1522,9 +1527,11 @@ static void remove_port_data(struct port *port)
  */
 static void unplug_port(struct port *port)
 {
-	spin_lock_irq(&port->portdev->ports_lock);
-	list_del(&port->list);
-	spin_unlock_irq(&port->portdev->ports_lock);
+	if (port->portdev) {
+		spin_lock_irq(&port->portdev->ports_lock);
+		list_del(&port->list);
+		spin_unlock_irq(&port->portdev->ports_lock);
+	}
 
 	spin_lock_irq(&port->inbuf_lock);
 	if (port->guest_connected) {
@@ -1962,6 +1969,9 @@ static void remove_vqs(struct ports_device *portdev)
 	struct virtqueue *vq;
 	bool multiport = use_multiport(portdev);
 
+	if (!portdev->in_vqs)
+		return;
+
 	virtio_device_for_each_vq(portdev->vdev, vq) {
 		struct port_buffer *buf;
 		unsigned int len;
@@ -1987,6 +1997,8 @@ static void remove_vqs(struct ports_device *portdev)
 	portdev->vdev->config->del_vqs(portdev->vdev);
 	kfree(portdev->in_vqs);
 	kfree(portdev->out_vqs);
+	portdev->in_vqs = NULL;
+	portdev->out_vqs = NULL;
 }
 
 static void virtcons_remove(struct virtio_device *vdev)
@@ -2188,6 +2200,9 @@ static int virtcons_freeze(struct virtio_device *vdev)
 
 	portdev = vdev->priv;
 
+	if (!portdev->in_vqs)
+		return 0;
+
 	/*
 	 * Block TX paths (put_chars, __send_to_port) before resetting the
 	 * device and tearing down virtqueues.  This prevents races with
@@ -2245,12 +2260,18 @@ static int virtcons_restore(struct virtio_device *vdev)
 	portdev = vdev->priv;
 
 	ret = init_vqs(portdev);
-	if (ret)
+	if (ret) {
+		list_for_each_entry(port, &portdev->ports, list)
+			WRITE_ONCE(port->portdev, NULL);
+		portdev->in_vqs = NULL;
+		portdev->out_vqs = NULL;
 		return ret;
+	}
 
 	virtio_device_ready(portdev->vdev);
 
 	list_for_each_entry(port, &portdev->ports, list) {
+		port->portdev = portdev;
 		port->in_vq = portdev->in_vqs[port->id];
 		port->out_vq = portdev->out_vqs[port->id];
 
-- 
2.53.0.windows.1



