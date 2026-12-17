Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797516990;
	b=Ogjl1dLDgvBLZY4ieVhKKC5y7i5q0njtp/wsHehj/oVCDtzQygwVCA+cg7KEXgrP4dOp
	 cDMpobT+g5qmxCkN/K+5JU7Tuzta99CNUMwgmp4JWXEoWhfbMN40L+BMvdlJeUF8XCdJd
	 gW6lHnP2EuiVCqVFmaH2yObXE9/wtnIE+J+Cht4KLrtCpYrXb4R7aw9CZiWzt4mvOe41m
	 /LEcMe6XbszmsZPOn5J7j5MiL5rGqUbGpvRRpML6TX2QuKMAJTh7ylXtOnAMJ6m35+Pe5
	 /v45aij+8LXmcyJ3sYU1cH0r7CvJcvQgqDjYV242NgcgrS+JHAI/8cxp4BmzhSSyzRA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797516990;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:In-Reply-To:X-Scanned-By:
	 X-Mimecast-Spam-Score:X-Mimecast-MFC-PROC-ID:X-Mimecast-Originator:
	 Content-Type:Content-Disposition;
	bh=HsxEGFGKx5qeMFD9QVkcGckRrq5Nw5jWMZJQ0XkP47w=;
	b=sF5wKkP8g0sXjlBW/5DnuTIe+OaQHbiXH3gW7BgwffK4bG5rIwEtpuidnNrc7MaLwHwE
	 9Lz3X2OJyZMRHlR1tgTq1msMA3DUgQNCN71JHCMP1zoFnqcQdRO9RhrdQILr7bAvVI3gY
	 dvHuDx64pYG53+FgtuH/fpqDoOAzDKYM1larLK0Nfdh+blHU7V4WUDZjg+Q5A349qRA1s
	 cpv1d22uUi0f62w/Z+Le1eyynf+gnfPmmxQ1HK/pjCjZRh8cWDM5Men6bmxKS2vBpCP0I
	 i3NEfuJPLCalp/PCm8xVa37W84tqAVffjWYdMfg+gv2aTOddBCKHmjZ+90SmPe4yLsg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b="C/6wmpco";
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C6ADF606A31D
	for <virtualization@lists.linux.dev>; Thu, 17 Dec 2026 14:16:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C6ADF606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=C/6wmpco
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797516988;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=HsxEGFGKx5qeMFD9QVkcGckRrq5Nw5jWMZJQ0XkP47w=;
	b=C/6wmpco/+QMwP2VWQNSDFb2uW7B9G7yMryYuwlByVqqNLcxnArtBO7c6t9hOuPzPphQ32
	6Oyi58CVEnGfxndQQ1gtZ/27Vs6EmicvajOuDiHelHZQr+A9hswNvzRcJMlwF8nYj60v5+
	dXkeWgEFSW0SSRzw7Z0PLRG+153eSpM=
Received: from mx-prod-mc-08.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-35-165-154-97.us-west-2.compute.amazonaws.com [35.165.154.97]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-257-_yzapqyQPFKIYmB1vu7FwQ-1; Thu,
 17 Dec 2026 14:16:24 +0000
X-MC-Unique: _yzapqyQPFKIYmB1vu7FwQ-1
X-Mimecast-MFC-AGG-ID: _yzapqyQPFKIYmB1vu7FwQ_1797516983
Received: from mx-prod-int-10.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-10.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.95])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-08.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id 84E451800488;
	Thu, 17 Dec 2026 14:16:23 +0000 (UTC)
Received: from redhat.com (unknown [10.44.32.31])
	by mx-prod-int-10.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id 025F7436;
	Thu, 17 Dec 2026 14:16:21 +0000 (UTC)
Date: Thu, 17 Dec 2026 15:16:19 +0100
From: Kevin Wolf <kwolf@redhat.com>
To: sashiko-reviews@lists.linux.dev
Cc: virtualization@lists.linux.dev, "Michael S. Tsirkin" <mst@redhat.com>,
	Eugenio Perez <eperezma@redhat.com>
Subject: Re: [RFC PATCH 2/3] virtio-blk: Support long serials
Message-ID: <ayPus0DFTi_IPNCG@redhat.com>
References: <20261216220002.165095-1-kwolf@redhat.com>
 <20261216220002.165095-3-kwolf@redhat.com>
 <sashiko-outbox-274093@kernel.org>
X-Mailing-List: virtualization@lists.linux.dev
List-Id: <virtualization.lists.linux.dev>
List-Post: <mailto:virtualization@lists.linux.dev>
List-Help: <mailto:virtualization+help@lists.linux.dev>
List-Subscribe: <mailto:virtualization+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:virtualization+unsubscribe@lists.linux.dev>
List-Owner: <mailto:virtualization+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
In-Reply-To: <sashiko-outbox-274093@kernel.org>
X-Scanned-By: MIMEDefang 3.6 on 10.30.177.95
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: VTfg53GFKgyrkRenyd9CYhJ1Q2CJTMnQSCt3mfBrYUY_1797516983
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

Am 16.12.2026 um 23:10 hat sashiko-bot@kernel.org geschrieben:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Medium] virtio_blk: serial_show() virtio_cread() races with PCI
>   device reset
> --
> 
> commit 8df581e75a803775d21691cc567f1a78aa91422f
> Author: Kevin Wolf <kwolf@redhat.com>
> 
> virtio-blk: Support long serials
> 
> This commit enables VIRTIO_BLK_F_EXT_GET_ID and reads serial_len from
> virtio config space in serial_show() so virtio-blk can retrieve serial
> numbers longer than 20 bytes.
> 
> > diff --git a/drivers/block/virtio_blk.c b/drivers/block/virtio_blk.c
> > index 9b51806489cd4..5eefd2ee7df2d 100644
> > --- a/drivers/block/virtio_blk.c
> > +++ b/drivers/block/virtio_blk.c
> 
> [ ... ]
> 
> > @@ -932,13 +932,25 @@ static ssize_t serial_show(struct device *dev,
> >  			   struct device_attribute *attr, char *buf)
> >  {
> >  	struct gendisk *disk = dev_to_disk(dev);
> > +	struct virtio_blk *vblk = disk->private_data;
> > +	struct virtio_device *vdev = vblk->vdev;
> > +	u8 len;
> >  	int err;
> >  
> >  	/* sysfs gives us a PAGE_SIZE buffer */
> > -	BUILD_BUG_ON(PAGE_SIZE < VIRTIO_BLK_ID_BYTES);
> > +	if (virtio_has_feature(vdev, VIRTIO_BLK_F_EXT_GET_ID))
> > +		virtio_cread(vdev, struct virtio_blk_config, serial_len,
> > +			     &len);
> > +	else
> > +		len = VIRTIO_BLK_ID_BYTES;
> > +	BUILD_BUG_ON(type_max(len) >= PAGE_SIZE);
> > +
> > +	/* Unsupported? Make it empty. */
> > +	if (!len)
> > +		return 0;
> >  
> > -	buf[VIRTIO_BLK_ID_BYTES] = '\0';
> > -	err = virtblk_get_id(disk, buf);
> > +	buf[len] = '\0';
> > +	err = virtblk_get_id(disk, buf, len);
> 
> [Severity: Medium]
> Can this virtio_cread() race with a PCI device reset?
> 
> During a PCI Function Level Reset, virtblk_freeze_priv() leaves the queue
> unfrozen (only quiesced) and resets the virtio device, after which
> pci_dev_save_and_disable() disables MMIO BAR decoding.  Without reset
> synchronization, a concurrent serial_show() reads the disabled BAR:
> 
> CPU0                             CPU1
> pci_reset_function()
>   pci_dev_save_and_disable()
>     virtio_pci_reset_prepare()
>       virtblk_freeze_priv()
>         blk_mq_quiesce_queue(q)
>         virtio_reset_device()
>       pci_disable_device()
>     pci_write_config_word(...)
>                                  serial_show()
>                                    virtio_cread(..., serial_len, &len)
>                                      vp_get() -> ioread8()  <-- reads 0xff
>                                    virtblk_get_id(disk, buf, 255)
> 
> Reading the disabled BAR violates PCI reset quiescing, can trigger PCIe
> Unsupported Request errors, and returns 0xff (255).  serial_show() then
> skips the !len check and queues a 255-byte VIRTIO_BLK_T_GET_ID request
> that fails once the queue unquiesces instead of returning an empty string.

This is not the only place that reads the config space from a sysfs
attribute function without synchronisation: The same pattern is
pre-existing for cache_type_show/store().

If reading 0xff is the only effect of an invalid access, serial_show()
still does the right thing. Requesting 255 bytes is allowed and a
correct device will supply a NUL terminator, too, that ensures that we
don't read garbage up to the 255 bytes limit where we put the NUL
ourselves.

It's worse in cache_type_show(), which will run into a BUG_ON(). I
suppose an ignored config space write in cache_type_store() could even
lead to an inconsistent state between device and driver/queue and
eventually data corruption on power loss.

> Caching serial_len during virtblk_probe() or synchronizing config reads
> with reset would avoid this race.

Caching serial_len would indeed be the easy solution here. Considering
that cache_type is affected, too, and it has a write side, for which
caching doesn't help, I suspect that we'll need a solution that actually
properly synchronises things and lets sysfs handlers wait until the
device is ready again. It feels a bit out of scope for this series,
though.

What is the preferred way forward here?

Kevin

