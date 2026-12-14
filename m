Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=5.135.90.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797255419;
	b=yjf5yzuvdqC2xFTIVFk2GAWcJwWL++5esgQnYybDZOHMzNudum5hoe3HpXieod9mP9DG
	 L5TAi/eEelXOBRQbgqNaLlTUw+3ajYCGSMFQCC0VQPu66niUJ8Ml+R9ogmecwUCK5esvu
	 0F1aJNC7J4u+2FB0rZlT2gBkaJgikxhZFvDk3jaJ/PugSk7gsJxwc577V9qYeZgnmNjI2
	 uoCCxhehl59k2cQ4jQtCcQiSXUbmDiK4ZSwT6xCdiHESasCk7brjZSzKLEqiaPW1EvVxv
	 qMxC5IZXf0NnewPKx409Ir1qJjivEt/tWEfnNM8ZMiQC7rDq0Ke7hROjq9XeHM9fm8g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797255419;
	h=DMARC-Filter:Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:From:Subject:To:CC:References:Content-Language:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Originating-IP:
	 X-ClientProxiedBy:X-OVH-CORPLIMIT-SKIP:x-ovh-tracer-id:X-VR-SPAMSTATE:
	 X-VR-SPAMSCORE:X-VR-SPAMCAUSE:DKIM-Signature;
	bh=lyQKntaMuWZKGPPfcuFoWYPzucK6GT4+GJt72Tfp5xg=;
	b=IS38nELdk2vNi9rAe5T7QcWO3hOHbio7xcMS/8f3l3ZIVDNYxXXc42E8SgFlbfLLPa8s
	 PPtjoJeixYWHAv+haZucgDySVDLWc2x+HfHxMlRDKg3TtoX2JMTVVWRpNRJfAUZhzSTyW
	 MoPidgb7Mx5VhfhNbhTlSZ00/cLqJFnKEJb8AxIkbvP1DBaeHezwQDn7DaObl0GA0IlAk
	 sgdRqR3av+HFoL3Ml7e5TBEikwNm8kjBkM5fDlzAFhmjKX7xtobqIaDMRd8AYEJioQ3Wv
	 pTWMcjW/QEYdyWrrzCr/EQ/eoGgP/8GdybNE7b+WD4xlyz62Whtq+nbCw8pUI3PTnWA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ovhcloud.com;
	spf=pass smtp.mailfrom=ovhcloud.com;
	dkim=pass header.d=ovhcloud.com header.i=@ovhcloud.com header.a=rsa-sha256 header.s=mailout header.b=m3+2LwJF;
	arc=none smtp.remote-ip=5.135.90.179
Received: from 2.mo15.mail-out.ovh.net (2.mo15.mail-out.ovh.net [5.135.90.179])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C3A65606A329
	for <virtualization@lists.linux.dev>; Mon, 14 Dec 2026 13:36:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C3A65606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=ovhcloud.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ovhcloud.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=ovhcloud.com header.i=@ovhcloud.com header.a=rsa-sha256 header.s=mailout header.b=m3+2LwJF
Received: from DAGFR12EX1.OVH.local (unknown [10.109.231.40])
	by mo15.mail-out.ovh.net (Postfix) with ESMTPS id 4jp1S14d4Dz3wm1;
	Mon, 14 Dec 2026 13:36:49 +0000 (UTC)
Received: from [10.46.228.166] (109.190.254.25) by DAGFR12EX1.OVH.local
 (172.16.2.121) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.58; Mon, 14 Dec
 2026 14:36:48 +0100
Message-ID: <b4a74f64-d010-4465-a0ef-981d0f88fbb9@ovhcloud.com>
Date: Mon, 14 Dec 2026 14:35:54 +0100
X-Mailing-List: virtualization@lists.linux.dev
List-Id: <virtualization.lists.linux.dev>
List-Post: <mailto:virtualization@lists.linux.dev>
List-Help: <mailto:virtualization+help@lists.linux.dev>
List-Subscribe: <mailto:virtualization+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:virtualization+unsubscribe@lists.linux.dev>
List-Owner: <mailto:virtualization+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
From: Dejan Sanader <dejan.sanader@ovhcloud.com>
Subject: Re: [PATCH] virtio_console: add console port to list before
 hvc_alloc()
To: <muratseker@meta.com>
CC: <amit@kernel.org>, <arnd@arndb.de>, <gregkh@linuxfoundation.org>,
	<linux-kernel@vger.kernel.org>, <rusty@rustcorp.com.au>,
	<virtualization@lists.linux.dev>
References: <20261101025955.3870851-1-muratseker@meta.com>
Content-Language: en-US
In-Reply-To: <20261101025955.3870851-1-muratseker@meta.com>
Content-Type: text/plain; charset="UTF-8"; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: CAS4.OVH.local (172.16.1.4) To DAGFR12EX1.OVH.local
 (172.16.2.121)
X-OVH-CORPLIMIT-SKIP: true
x-ovh-tracer-id: 17361939517378558064
X-VR-SPAMSTATE: OK
X-VR-SPAMSCORE: 0
X-VR-SPAMCAUSE: dmFkZTFs18Luh8ECMlb7AQyO6MgNRRqgs3RpBF15awA2k30HpeXGFzLldubSR14TnGJURdX0B83V0MRN0/bAKoDyPIvPBCiQtC7IlJzCZnarwX7iC1SKy1/PcxRDQimLOgbrxXu6znjBXzufyyYB1DZW87bghln4DWNTRCUdnz+G1glWB6wO7ZlL1acE/m0CYaLh2wRcb6DJC/DEce5Cne4g4K/tQcP6LvHH6Qe5F3BBVxIupb0QoaPJKEbLdnZXu98nh7QHU1F5mE3FdjPnIAAN101XEDeO6N3Awzx9lzYc5ZjZM+eBObUeher/jFqEBPIO3rz2j4KrXzAF1oGpYgrUN7a5HYmYe4LXsMKSUlAYsNzifc/nszzsUDJrVK71AWGq0SlwtqdLE4BieG2ZYvrKZMcX1AwesCUA9iuvnLcuLewm6wjkKJXADM2NWalUzlHfTq6DUhfMX+cgw1cVPUIjt5naVae66s2DNp/ELtr8+lsKb6z38cefTM1yUs8QT9KSmWZyrMdf4aJ28cr31fBYgW7FQZveCilWiiJrYKBie7db0+XvAAhc/CQ3p7mE1knEwKISjSxDpmsFmy+Fg+2dJy2ZIHMHCZ/DyqqaK/3oaHQrojZNeUtIp3jdErlv3CbCGQAMLjdPjss1T8oWHk3Z3dEvBxNsCarzMpfxb3ac8sPu3g
DKIM-Signature: a=rsa-sha256; bh=lyQKntaMuWZKGPPfcuFoWYPzucK6GT4+GJt72Tfp5xg=;
 c=relaxed/relaxed; d=ovhcloud.com; h=From; s=mailout; t=1797255410; v=1;
 b=m3+2LwJFaichwNg3glr6AKpg9mA8Ke+y//fQMS/64k6JjoKYS+DX6/qJ5VvuAOTxVqBlNfQw
 YUxXJQ53IVFuKb0CW0hGFt5ESD7M78JHf79lMRBIDWMgdFcGr1rxyC3ksXN/Z31JDTBVyf/TWHp
 k87rzyD9DkYeijYqBs/NBBg0=

Hi Murat,

I ran into the same lost-replay problem independently (logged hvc0 as
the only boot console for guests) and ended up with an equivalent change
made by my little AI companion.

Since I really don't have a clue at what I am doing I don't feel
confident in spitting out its proposal which seems to be working in the
race rightfully reported by Sashiko.

Setup: x86_64 guest under QEMU/KVM (libvirt, OVMF), 4 vCPUs,
virtio-serial with max_ports=1 (so no VIRTIO_CONSOLE_F_MULTIPORT, the
add_port() -> init_port_console() path during probe), virtconsole on
port 0, console=hvc0 loglevel=7 initcall_debug. Mainline at v7.4-rc6
plus current fixes, x86_64_defconfig + kvm_guest.config:

   unpatched:             5/5 boots lose the replay (log starts ~0.55s),
                          no hang
   with your patch:       11/20 boots hang in the middle of the replay
                          (hvc0 output stops after 11..271 lines, all at
                          [    0.0...]), the other 9 boot with the full log
   with the change below: 20/20 boots with the full log from
                          [    0.000000], no hang

With a MULTIPORT device (libvirt's default virtio-serial controller)
your patch works fine, as the port is already on portdev->ports when
the CONSOLE_PORT control message triggers init_port_console().

The change below, on top of your patch, makes the port visible on
portdev->ports before init_port_console() in the non-multiport case,
so out_intr() finds it and never flushes out_vq behind
__send_to_port()'s back. As find_port_by_vq() takes a reference, the
new error path drops the port with kref_put() instead of kfree(). That
error path (hvc_alloc() or ida failure) is untested.

It also closes the (much smaller) window that already exists without
your patch, between init_port_console() returning and the port being
added to portdev->ports, if another CPU prints in between.

Feel free to fold it into a v2.

The race analysis and the change were done with the help of an AI
coding assistant (Claude); I ran the tests above myself.

diff --git a/drivers/char/virtio_console.c b/drivers/char/virtio_console.c
index 52bef63b6..0404324a1 100644
--- a/drivers/char/virtio_console.c
+++ b/drivers/char/virtio_console.c
@@ -1461,20 +1461,29 @@ static int add_port(struct ports_device 
*portdev, u32 id)
  		 * the generic port implementation.
  		 */
  		port->host_connected = true;
-	else if (!use_multiport(port->portdev)) {
+
+	/*
+	 * Make the port visible to the virtqueue callbacks before it can
+	 * become a console: init_port_console() may register the hvc
+	 * console, which then writes to out_vq right away.  If out_intr()
+	 * could not find the port, it would flush out_vq without holding
+	 * outvq_lock, racing with __send_to_port().
+	 */
+	spin_lock_irq(&portdev->ports_lock);
+	list_add_tail(&port->list, &port->portdev->ports);
+	spin_unlock_irq(&portdev->ports_lock);
+
+	if (!is_rproc_serial(port->portdev->vdev) &&
+	    !use_multiport(port->portdev)) {
  		/*
  		 * If we're not using multiport support,
  		 * this has to be a console port.
  		 */
  		err = init_port_console(port);
  		if (err)
-			goto free_inbufs;
+			goto unlist_port;
  	}

-	spin_lock_irq(&portdev->ports_lock);
-	list_add_tail(&port->list, &port->portdev->ports);
-	spin_unlock_irq(&portdev->ports_lock);
-
  	/*
  	 * Tell the Host we're set so that it can send us various
  	 * configuration parameters for this port (eg, port name,
@@ -1491,7 +1500,15 @@ static int add_port(struct ports_device *portdev, 
u32 id)
  						 port, &port_debugfs_fops);
  	return 0;

-free_inbufs:
+unlist_port:
+	spin_lock_irq(&portdev->ports_lock);
+	list_del(&port->list);
+	spin_unlock_irq(&portdev->ports_lock);
+	device_destroy(&port_class, port->dev->devt);
+	cdev_del(port->cdev);
+	/* A virtqueue callback may still hold a reference to the port. */
+	kref_put(&port->kref, remove_port);
+	goto fail;
  free_device:
  	device_destroy(&port_class, port->dev->devt);
  free_cdev:


-- 
Dejan

