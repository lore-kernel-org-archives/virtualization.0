Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797517724;
	b=L4bCdTxPPEKdGHX95fV8sKFxBc/ZsohwbJQOCi9uQ3hZdtWeWQ/juT6PCQKfD8DaZdgr
	 omEBPFPlbi/pYl6VajQv55LG2IsJZeQoXQu0fwPkvsQDAqWLLDdu6XrnQoUpEjMHvVUNP
	 bVo8xqawRadhOWbkZ70q0a2XPRZTLrtamdhGRWr4twHUj0G6QDenK0xETxWhGeIv7FmWn
	 vbyvVchmPsN4o00OIZLLj4t2NI+3mqqzm9DtKdWVHvgUiHjBU9Em3YIxfSAx0JdKAD95W
	 JZGwI65IB4hDsbwY1mF+9tcQiG7PyO+zgO6//p8YB37V5nEdrAo5gSyZYrQKcet5vww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797517724;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:In-Reply-To:X-Scanned-By:
	 X-Mimecast-Spam-Score:X-Mimecast-MFC-PROC-ID:X-Mimecast-Originator:
	 Content-Type:Content-Disposition;
	bh=rHbMv+7sHlfwMrSkwVG8AAYd1AwxYnnkY67p5O6Mxnc=;
	b=wJRblERiJdHp2P+ps0p8jiRdyhWfmINC844oLZWIFaogOgdRjrpwQeEOgBrYGT5Qw+tn
	 N2K71bcNqOwEeotUgtra67ed/K7WosBbIa45Z/WPxcmtvf9vurwirkpt/K9S33G8+KUFg
	 BtohNJ4rnleoRTGVIh0I4h3BdAuNg1wcfwex1O+lcRiGqJ+HO6r8BXDFMO3XP5w5bK5z9
	 p8cGEwCbik40WhFLqoyuCrB58WpDbYH6U59/Dbh2Yx7V6NdrAVnRmVfveo80EQ+p5Ry69
	 6Gd0y4z0zUvFvTCMRpZDDXmruNaWOj5zO70DBgYSYGQX/erNFVMIJ5XXTv6kUv6V+wg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b="IxS9l/HO";
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7245E606A323
	for <virtualization@lists.linux.dev>; Thu, 17 Dec 2026 14:28:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7245E606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=IxS9l/HO
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797517722;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=rHbMv+7sHlfwMrSkwVG8AAYd1AwxYnnkY67p5O6Mxnc=;
	b=IxS9l/HOBk51QcOi6t80Q2/J6SLPz3PkEPHGjjcEW9cSRgcCqrU2L9X3FCxZbz+5779lpR
	MvOyhSKelTFcbMKyhwJOGfSg80uqGkTzLCKOF4KP4zHgZNdCBDy3f2zk7Fj0rHUgdMYOMx
	VX2VQQHp1gGY61WBdr5aeAeUcitwy/c=
Received: from mx-prod-mc-06.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-35-165-154-97.us-west-2.compute.amazonaws.com [35.165.154.97]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-552-64tUnBBWPFOiRy1wXEagYw-1; Thu,
 17 Dec 2026 14:28:38 +0000
X-MC-Unique: 64tUnBBWPFOiRy1wXEagYw-1
X-Mimecast-MFC-AGG-ID: 64tUnBBWPFOiRy1wXEagYw_1797517717
Received: from mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.93])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-06.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id 7BBDF1800544;
	Thu, 17 Dec 2026 14:28:37 +0000 (UTC)
Received: from redhat.com (unknown [10.44.32.31])
	by mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id E6346180034F;
	Thu, 17 Dec 2026 14:28:35 +0000 (UTC)
Date: Thu, 17 Dec 2026 15:28:33 +0100
From: Kevin Wolf <kwolf@redhat.com>
To: sashiko-reviews@lists.linux.dev
Cc: virtualization@lists.linux.dev, "Michael S. Tsirkin" <mst@redhat.com>,
	Eugenio Perez <eperezma@redhat.com>
Subject: Re: [RFC PATCH 3/3] virtio-blk: Support device_id and scsi_name
Message-ID: <ayPxkUraWh7LOViu@redhat.com>
References: <20261216220002.165095-1-kwolf@redhat.com>
 <20261216220002.165095-4-kwolf@redhat.com>
 <sashiko-outbox-274091@kernel.org>
X-Mailing-List: virtualization@lists.linux.dev
List-Id: <virtualization.lists.linux.dev>
List-Post: <mailto:virtualization@lists.linux.dev>
List-Help: <mailto:virtualization+help@lists.linux.dev>
List-Subscribe: <mailto:virtualization+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:virtualization+unsubscribe@lists.linux.dev>
List-Owner: <mailto:virtualization+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
In-Reply-To: <sashiko-outbox-274091@kernel.org>
X-Scanned-By: MIMEDefang 3.4.1 on 10.30.177.93
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: v6NukZT6V7FdAGyfWoMpBMJfnHfu3l1InruqjCeQWYE_1797517717
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

Am 16.12.2026 um 23:09 hat sashiko-bot@kernel.org geschrieben:
> Thank you for your contribution! Sashiko AI review found 2 potential
> issues to consider:
> - [Critical] virtio-blk: virtblk_attrs_are_visible() reads config before
>   feature check
> - [Low] virtio-blk: missing Documentation/ABI entries for device_id and
>   scsi_name
> --
> 
> commit df1adb10c4e21510df78d95eb168732b7eeca767
> Author: Kevin Wolf <kwolf@redhat.com>
> 
> virtio-blk: Support device_id and scsi_name
> 
> This commit generalizes virtblk_get_id() to take an identifier type and
> exposes device_id and scsi_name sysfs attributes when
> VIRTIO_BLK_F_EXT_GET_ID is negotiated and the corresponding length is
> non-zero.
> 
> > diff --git a/drivers/block/virtio_blk.c b/drivers/block/virtio_blk.c
> > index 5eefd2ee7df2d..8d55bb8ed9ec6 100644
> > --- a/drivers/block/virtio_blk.c
> > +++ b/drivers/block/virtio_blk.c
> 
> [ ... ]
> 
> > @@ -1220,6 +1254,8 @@ static DEVICE_ATTR_RW(cache_type);
> >  static struct attribute *virtblk_attrs[] = {
> >  	&dev_attr_serial.attr,
> >  	&dev_attr_cache_type.attr,
> > +	&dev_attr_device_id.attr,
> > +	&dev_attr_scsi_name.attr,
> >  	NULL,
> >  };
> 
> [Severity: Low]
> Should these new sysfs attributes (device_id and scsi_name) be documented
> under Documentation/ABI?  Documentation/filesystems/sysfs.rst requires
> all new sysfs attributes to have ABI documentation covering their format
> and visibility.

I skipped this because none of the existing sysfs attributes in
virtio-blk are documented there. If documentation is desired, it should
probably be added for all of them.

> > @@ -1230,11 +1266,25 @@ static umode_t virtblk_attrs_are_visible(struct kobject *kobj,
> >  	struct gendisk *disk = dev_to_disk(dev);
> >  	struct virtio_blk *vblk = disk->private_data;
> >  	struct virtio_device *vdev = vblk->vdev;
> > +	u8 len;
> >  
> >  	if (a == &dev_attr_cache_type.attr &&
> >  	    !virtio_has_feature(vdev, VIRTIO_BLK_F_CONFIG_WCE))
> >  		return S_IRUGO;
> >  
> > +	if (a == &dev_attr_device_id.attr) {
> > +		virtio_cread(vdev, struct virtio_blk_config, device_id_len,
> > +			     &len);
> > +		if (!virtio_has_feature(vdev, VIRTIO_BLK_F_EXT_GET_ID) || !len)
> > +			return 0;
> > +	}
> > +	if (a == &dev_attr_scsi_name.attr) {
> > +		virtio_cread(vdev, struct virtio_blk_config, scsi_name_len,
> > +			     &len);
> > +		if (!virtio_has_feature(vdev, VIRTIO_BLK_F_EXT_GET_ID) || !len)
> > +			return 0;
> > +	}
> 
> [Severity: Critical]
> Can this call virtio_cread() past the end of the device's config space
> when VIRTIO_BLK_F_EXT_GET_ID is not negotiated?
> 
> virtblk_probe() calls device_add_disk() with virtblk_attr_groups for every
> device, so virtblk_attrs_are_visible() runs regardless of negotiated
> features.  Devices without VIRTIO_BLK_F_EXT_GET_ID (or later config
> fields) can legitimately expose a config space smaller than 60 bytes.
> 
> On modern virtio-pci, vp_get() hits BUG_ON(offset + len > mdev->device_len)
> and crashes the kernel during probe.  Checking virtio_has_feature(vdev,
> VIRTIO_BLK_F_EXT_GET_ID) before virtio_cread(), or using
> virtio_cread_feature(), avoids reading past the config space.

Will fix.

Kevin

