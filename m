Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798463286;
	b=KTYtBCbd379GH0V2iEwezUwuuFMTLoZhu74gii6961d3yrHPp8cto8ONEjXzMU3ctLIm
	 iliasGNwWmEkNv1vXDdDf7L1eq3oM0YS9FPzYrQh2G1P38nVu/HSIYqG/WQ7YWQV1ZK6E
	 BAbg+RcS6xD0OfO0gKTdvfMc6oviCkTddrENQMcWWrhJKn4WoodIJ1x7IVNTbvcN6oaT0
	 HwlH5vZUzlvbCjSqCzr+gT0j8qs7xrf8zvsE+Ncg3aHOnOjH+8loX1Oib2Rdi+8SSHlrk
	 FDkyfcIjjLgrYUGvVo/AdwSd4zIfB0JG+LeMuPVKvxNdPPrnPOOrmNyrwC3UbXX5yjw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798463286;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:In-Reply-To:X-Mimecast-Spam-Score:X-Mimecast-MFC-PROC-ID:
	 X-Mimecast-Originator:Content-Type:Content-Disposition;
	bh=Kyll/3C1xPVBRgsmYS50eCmnFjk9HuP1PRENceZ0S0Q=;
	b=z0gU5ewxPyAPr7Gb+ZcmmoTVlsMhc8I2WAU8Cn2JQHpxZImlqJQ4krBxHYla4jP68pYQ
	 w2GpM/ow+CZt8u3YwskHRjRn+NIr6P+TktenimpxoKXSBpkhBKSBV/ieqYQYWaAHxB7n8
	 dp9DPab7Tsy/dG0/C4nVwCVVHOpcH8NXNVje12KxOqIQ9CzarQMM8z2INICzFXmaawsNV
	 Id8tN4ASlv1Dd4pzsYatsRX0MBQWWaTO6VomoXFZHr55FgSPKyvReN5609StUxz2MM/9Z
	 gRBvaSUD8YAF9LScZDzXDXtLAOavvzXUu79CPqrgNeTa5+Y/Nzl2XJuGvwyNheHgM5w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=XdbKxwAq;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BEBDF606A682
	for <virtualization@lists.linux.dev>; Mon, 28 Dec 2026 13:08:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BEBDF606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=XdbKxwAq
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1798463284;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=Kyll/3C1xPVBRgsmYS50eCmnFjk9HuP1PRENceZ0S0Q=;
	b=XdbKxwAqY7xt6Zt3GZ0y1+hcgt0ToBXP9rgEQmeh7YjFW6A6CwiTR0V04Z/ExQiNnLztsr
	NLmgpUiO1t1ZCfI0lEokBCbXS2Aj2+PmswsmIGCEvMOycDLsRKwrG7ANDN8ocgiGL2OO5Y
	LT/Bw7v/boGzfQaIvFlaSpwNOVLPldQ=
Received: from mail-wr1-f72.google.com (mail-wr1-f72.google.com
 [209.85.221.72]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-114-VYsbvEejN9eQSNNiOyq76A-1; Mon, 28 Dec 2026 13:08:02 +0000
X-MC-Unique: VYsbvEejN9eQSNNiOyq76A-1
X-Mimecast-MFC-AGG-ID: VYsbvEejN9eQSNNiOyq76A_1798463281
Received: by mail-wr1-f72.google.com with SMTP id ffacd0b85a97d-4effa5992feso3219435f8f.2
        for <virtualization@lists.linux.dev>; Mon, 28 Dec 2026 05:08:02 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798463281; x=1799068081;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Kyll/3C1xPVBRgsmYS50eCmnFjk9HuP1PRENceZ0S0Q=;
        b=a58yXoBzWjlXDOUGiYd+rEPVBo3+EDyGbmMx15KxFlYDerHLJ09zmfzK2oNZHF2OUv
         loQygcsA/3GtkPK7VeM19/CBl0M1Vs3i6w6NmqZ//HU5k/au86ChMCNwf77a2/k3Fa6j
         c8YHsAlnQ3e8nJ9VEfQ76BtDzw/Rm1d8Zycrm+Hu3ixCgyQ3Cvla4WxCsQtQHJ/Xdizr
         FQzFZf7uIUyBLKhnyFWRDtOLM2zTfEaiPMGOs6pKqq/L2ipbB9PJIDWhemYJIEymeQ6Q
         AlMheaf3w8L2z09yWlr4XdDl55MYSii90X4lNe1OFtZlsDJyNKDVcFMoNxUtrb5fXBR6
         cXjw==
X-Forwarded-Encrypted: i=1; AL+hErG5hI8qd8UxYaKSCtHj+RfPEvI929JrTKB/LREiF0iu6LxPu10AO/vf9o8SaKDdWiETiCwZwc98IUhbLONU8w==@lists.linux.dev
X-Gm-Message-State: AB4q+uGBZwM1JYukpcsuPCQ2peaGFpNESGTyg46H/o33qNKh1WBQwQHG
	OHisEmST5DVO/6/0bficVQbULxaYeXPUA3I3lriTPbOo+LsTeuIkGdzzeHOyEsE0zPi6Pesehza
	sw6FyJr4SPquQPFg3l6ivc4PKGCNPU12iATiOvK2P5SoKa2V3MTbsJIiMCgJkUi2eBytW
X-Gm-Gg: AZFdTZcMplrrbYVTRpbvKDqDm5WFk+Bly9zeEuafo6OIEGr8OhLPsJD6KF1egQOJxEC
	IL9LO1kB9tEHGD1lwVT91zYburmZKOKodozeKpSw/x78iLQ2iUDzTtJUr0AULX+qQsrswhyjnRf
	lk22dCkqZ3pV3auDAvZJPdg5EDlJCmLtgBPIw3Q4JZqgplUIA0jptbZd9NtAOR4TaVqFoYN0YPF
	zlztp3ETm0udDIHpk3sSRO11jFw75XDqrXgcut0i3h0sDwpgIh0gF9OyTKTW5TuROO97UhT7yqm
	DA4CdGkdqwFC7UeX6bYEX330SoDL0vEIUmDLJrilOgJUttjzIOOJJ+sUbKLsVLpjIeFpEWoVbLI
	GT9R++aEORfJxFP9EBXN0NiV8hQomkxOmMQPzhQbOlY674sSn6FJ3fw==
X-Received: by 2002:adf:d02a:0:b0:4d6:2a4e:17a0 with SMTP id ffacd0b85a97d-4f00deefd00mr26730872f8f.40.1798463280853;
        Mon, 28 Dec 2026 05:08:00 -0800 (PST)
X-Received: by 2002:adf:d02a:0:b0:4d6:2a4e:17a0 with SMTP id ffacd0b85a97d-4f00deefd00mr26730802f8f.40.1798463280191;
        Mon, 28 Dec 2026 05:08:00 -0800 (PST)
Received: from redhat.com ([2a0d:6fc0:1503:5600:8d78:c0aa:572c:214a])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef9d2c7288sm58082944f8f.58.2026.12.28.05.07.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 05:07:59 -0800 (PST)
Date: Mon, 28 Dec 2026 08:07:56 -0500
From: "Michael S. Tsirkin" <mst@redhat.com>
To: Shahar Shitrit <shshitrit@nvidia.com>
Cc: netdev@vger.kernel.org, jasowang@redhat.com, pabeni@redhat.com,
	virtualization@lists.linux.dev, parav@nvidia.com, yohadt@nvidia.com,
	xuanzhuo@linux.alibaba.com, eperezma@redhat.com, jgg@ziepe.ca,
	kevin.tian@intel.com, kuba@kernel.org, andrew+netdev@lunn.ch,
	edumazet@google.com, gal@nvidia.com, tariqt@nvidia.com,
	jiri@nvidia.com, feliu@nvidia.com
Subject: Re: [PATCH net 0/2] virtio_pci: Lock admin virtqueue info across
 driver bind and unbind
Message-ID: <20261228080730-mutt-send-email-mst@kernel.org>
References: <20261222153907.3967572-1-shshitrit@nvidia.com>
 <20261228071731-mutt-send-email-mst@kernel.org>
 <37b1ddb9-c33a-4f17-a025-2458e64b1dc3@nvidia.com>
X-Mailing-List: virtualization@lists.linux.dev
List-Id: <virtualization.lists.linux.dev>
List-Post: <mailto:virtualization@lists.linux.dev>
List-Help: <mailto:virtualization+help@lists.linux.dev>
List-Subscribe: <mailto:virtualization+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:virtualization+unsubscribe@lists.linux.dev>
List-Owner: <mailto:virtualization+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
In-Reply-To: <37b1ddb9-c33a-4f17-a025-2458e64b1dc3@nvidia.com>
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: ax8hvhEGOwEsuw_WPgzwiNHKFt-IcUvP8n3o_0Syix8_1798463281
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

On Mon, Dec 28, 2026 at 02:27:08PM +0200, Shahar Shitrit wrote:
> 
> 
> On 28/12/2026 14:17, Michael S. Tsirkin wrote:
> > On Tue, Dec 22, 2026 at 05:39:05PM +0200, Shahar Shitrit wrote:
> >> This series fixes unprotected access to the admin virtqueue info while
> >> a virtio type specific driver (e.g. virtio_net) binds to or unbinds
> >> from the PF. It makes every access to admin_vq.info take the admin
> >> virtqueue lock.
> >>
> >> The admin virtqueue belongs to virtio-pci, but it is set up and deleted
> >> together with the other virtqueues when the type specific driver binds
> >> or unbinds. The PF stays bound to virtio-pci meanwhile, so
> >> virtio_vfio_pci can still send admin commands for its VFs.
> >> Commit 4199107e3912 ("virtio_pci_modern: treat
> >> vp_dev->admin_vq.info.vq pointer as static") assumed no VF exists in
> >> that window, which is wrong.
> >>
> >> For example, unloading virtio_net from the PF and then stopping a VM
> >> with a VF bound to virtio_vfio_pci sends an admin command to stop the
> >> VF. It uses the freed admin virtqueue and crashes the host. With this
> >> series the command fails with -EIO instead.
> >>
> >> Patch 1 fixes this use-after-free on unbind: clear admin_vq.info under
> >> the admin virtqueue lock when the queue is deleted, and check it under
> >> the lock before sending a command.
> >>
> >> Patch 2 fixes the remaining races with bind and unbind: take the lock
> >> when setting up and cleaning up the queue, so a command can no longer
> >> read admin_vq.info while it is written, or be left pending on a queue
> >> that is about to be deleted.
> >>
> >> Signed-off-by: Shahar Shitrit <shshitrit@nvidia.com>
> >>
> >> Shahar Shitrit (2):
> >>   virtio_pci: Fix admin virtqueue use-after-free after driver unbind
> >>   virtio_pci: Access the admin virtqueue only under its lock
> > 
> > Why is this "net" - looks like a virtio core patchset?
> 
> Right, this belongs in virtio core. Unloading virtio_net is the
> reproducer, but the bug is in the virtio-pci admin virtqueue lifetime
> and synchronization. I'll resend and drop the net designation.

pls try to address the spinlock lifetime issue too, given your
patches poke at that spinlock.

> > 
> >>  drivers/virtio/virtio_pci_common.c | 20 +++++++++++++++++---
> >>  drivers/virtio/virtio_pci_common.h |  2 +-
> >>  drivers/virtio/virtio_pci_modern.c | 23 +++++++++++++----------
> >>  3 files changed, 31 insertions(+), 14 deletions(-)
> >>
> >> -- 
> >> 2.49.0
> >>
> 
