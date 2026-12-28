Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798460280;
	b=etvHMjvrGZaHFkuoWaU9qQv/zNmXwq90OMRBGhNMcVQn7mFSY/87yXBPOELO4b1Jr1eO
	 GVSX4UM0dcm+/0SPRNrnonfqUzhdbB2OhWUoSm9fZZtIz+F6VREpfygIm383oI5ZulzBP
	 ZgXMSyFBAX5ZB4Waasp51NxzU/65tDFXXo8/XDqtCDmqaIIOoMwiWC8HZX+Aa94TcO0+N
	 vdd8TnG4abwary8ttdz22GPGSl+LzKgh3V47JG53RzkcnbwshzK3DhX62851mVB+/vEIu
	 4GrDHdlRVX3TU8KiKoypVdoMfZiH2XApFwvDh/qLD7Oo8GdNhXCaV1DieH6oSACCcLA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798460280;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:In-Reply-To:X-Mimecast-Spam-Score:X-Mimecast-MFC-PROC-ID:
	 X-Mimecast-Originator:Content-Type:Content-Disposition;
	bh=jx/zcyVMF16rKeAAWy8qa6OycRGcciHKdc+11F8jJsQ=;
	b=0SSoAN+coswSmtWd8K9McT9FQiXcmV3Xp32B5YbsF7Mh28S6AzwfmAxsarGTSVVlYz57
	 CTGG+HC7lZZtUJIDgZtazocz/317xXScUJwulimF2/Qwbm4DRoljPydzVryiCYdH7brbc
	 FiQS0c3dl5n2r1uCijaNx/ZAIT+3NqD9Tigr5O+29Cl1m8BpvSmjn3hbsP8hPoTdHyK0S
	 rppq9J68tU+K47sQU0ck8ES0JSGuBxg9CHMVvNRrH7A7aMojXHvwtI6JIr+ZPshsSURHd
	 jZVlxKiP66FGl3gz9p4c9jCw55OX59NtebiwT5cNu8ewIZmK0wUcBzlN3e9FlrBwxUg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b="X/0XAUw4";
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B596D606A682
	for <virtualization@lists.linux.dev>; Mon, 28 Dec 2026 12:17:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B596D606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=X/0XAUw4
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1798460278;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=jx/zcyVMF16rKeAAWy8qa6OycRGcciHKdc+11F8jJsQ=;
	b=X/0XAUw4OATP863x31CNn+fYFOXP6sJKEcQsoqMPF3TUb++tvGoqGAEZdIUrEdFR9W8kvJ
	BwBOBjr7v6wcIbPez7ziXh0iBQCkcoVpe0tmrJt/YZWHNmaW6jGn4JxcqpuSE3dsiSturo
	zs92CcNiRwSRrv/8K7J8n6BRqybTu8Y=
Received: from mail-wr1-f72.google.com (mail-wr1-f72.google.com
 [209.85.221.72]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-256-ASsDccgKPDORgAU1pCmHdQ-1; Mon, 28 Dec 2026 12:17:56 +0000
X-MC-Unique: ASsDccgKPDORgAU1pCmHdQ-1
X-Mimecast-MFC-AGG-ID: ASsDccgKPDORgAU1pCmHdQ_1798460275
Received: by mail-wr1-f72.google.com with SMTP id ffacd0b85a97d-4f16d2572d7so295281f8f.0
        for <virtualization@lists.linux.dev>; Mon, 28 Dec 2026 04:17:56 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798460275; x=1799065075;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=jx/zcyVMF16rKeAAWy8qa6OycRGcciHKdc+11F8jJsQ=;
        b=lWmk8327vD4UzD7as2SA0euhhe1d+dvbtJfrMSKZz+u7mn0cbKeBd/ERUTJyI7ziSl
         YM6uG7EzVpkv0hi17/AuF1lrB2y3WthtMCktAnZ66dHrRnaT3POAamjlUyRZcNN2xC6K
         Bu6rTOk0d9R5qbx4yulvRBw3b3vqV184kyRW35qSQ8AADKLkxhAfvgAc2dAMgdVK2JAu
         UWEiGWu3rkw6hy3WH58dde6dZOfqwuPubRSsD2XoUkJaN/SNFn4ic5vSeHM6VtXTKVMJ
         rykJmgIQaB7v5s37QRRYEsiTjNJdgAqBPShHDhCP4w1MGiCsVSt9nzaILPjuVKHaZioI
         F3HA==
X-Forwarded-Encrypted: i=1; AL+hErFBZEsRzW7tLRATyYHzvJtleY4osnwJcqX8vXfQSyoVyJQP7bOBJ6/+x3Tl9ZKR3K9iKmtt1qJr1F6Wh9JVfA==@lists.linux.dev
X-Gm-Message-State: AB4q+uG+v3lbrJaV4giu9VYWHpavozjAZpEg4pMZMs7nQMkY4RfVe3Ro
	79V1VJ0yUaE0IMCgR0MothmHnnAlEB1SV4LZB2vSCfAZU7tr/b52QtS+EIr14vF7Zsusp4yrh7q
	mVYnJCJAxCvYTwqnor+hwpUc4TUIz+W0JRybUxixB9URpbwppjNyFy2njgiY1HQFwONCX
X-Gm-Gg: AZFdTZcgkfKwy28rCep9/kIvZW0ehJJeeXi7/+v/CkerRfC4pW7aYoz/Y8s2Kwc/y7P
	6jAZOQzLWDD1b6mfCcLhL2fX3yUbwU7GfdgS9vFQY7AFSCAK1nxTcbu7IqaDnJrgcw8qXT2Tmcc
	yV/xIW4awtFQ2OTdBJJJDyRmKo6pVMX8WY5wRYuVZd2Sa2XUiS6lsYs4gdf8urmS0JU9qbe4l1n
	Uooak256By2RIGeetsgcZNScr/gSgjTTqt2of1Yv58AmRbRtFQDd0xsoSosonLnQ2DZi9rOdlh5
	8BO8Hr1JqLdfvPC8lJtY9XsfywC1rw/aeMUFgvz1XG/Kx9F5hSfelRAoFEfSTPUHnOlS6Gl8IKg
	Nnb1tQC23INPXGA2sxnLiquu3mm4JRjIr1Zrn5M3KLXjfqak2LEnDaA==
X-Received: by 2002:a05:6000:40cc:b0:4f1:5595:51b6 with SMTP id ffacd0b85a97d-4f15595538amr17050191f8f.31.1798460275153;
        Mon, 28 Dec 2026 04:17:55 -0800 (PST)
X-Received: by 2002:a05:6000:40cc:b0:4f1:5595:51b6 with SMTP id ffacd0b85a97d-4f15595538amr17050137f8f.31.1798460274613;
        Mon, 28 Dec 2026 04:17:54 -0800 (PST)
Received: from redhat.com ([2a0d:6fc0:1503:5600:8d78:c0aa:572c:214a])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f14e68a588sm27362726f8f.5.2026.12.28.04.17.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 04:17:53 -0800 (PST)
Date: Mon, 28 Dec 2026 07:17:50 -0500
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
Message-ID: <20261228071731-mutt-send-email-mst@kernel.org>
References: <20261222153907.3967572-1-shshitrit@nvidia.com>
X-Mailing-List: virtualization@lists.linux.dev
List-Id: <virtualization.lists.linux.dev>
List-Post: <mailto:virtualization@lists.linux.dev>
List-Help: <mailto:virtualization+help@lists.linux.dev>
List-Subscribe: <mailto:virtualization+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:virtualization+unsubscribe@lists.linux.dev>
List-Owner: <mailto:virtualization+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
In-Reply-To: <20261222153907.3967572-1-shshitrit@nvidia.com>
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: 9sf9T1ufXNfvQ0E5r1fM8EkZ6IpZRe7-8LefhVszKbE_1798460275
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

On Tue, Dec 22, 2026 at 05:39:05PM +0200, Shahar Shitrit wrote:
> This series fixes unprotected access to the admin virtqueue info while
> a virtio type specific driver (e.g. virtio_net) binds to or unbinds
> from the PF. It makes every access to admin_vq.info take the admin
> virtqueue lock.
> 
> The admin virtqueue belongs to virtio-pci, but it is set up and deleted
> together with the other virtqueues when the type specific driver binds
> or unbinds. The PF stays bound to virtio-pci meanwhile, so
> virtio_vfio_pci can still send admin commands for its VFs.
> Commit 4199107e3912 ("virtio_pci_modern: treat
> vp_dev->admin_vq.info.vq pointer as static") assumed no VF exists in
> that window, which is wrong.
> 
> For example, unloading virtio_net from the PF and then stopping a VM
> with a VF bound to virtio_vfio_pci sends an admin command to stop the
> VF. It uses the freed admin virtqueue and crashes the host. With this
> series the command fails with -EIO instead.
> 
> Patch 1 fixes this use-after-free on unbind: clear admin_vq.info under
> the admin virtqueue lock when the queue is deleted, and check it under
> the lock before sending a command.
> 
> Patch 2 fixes the remaining races with bind and unbind: take the lock
> when setting up and cleaning up the queue, so a command can no longer
> read admin_vq.info while it is written, or be left pending on a queue
> that is about to be deleted.
> 
> Signed-off-by: Shahar Shitrit <shshitrit@nvidia.com>
> 
> Shahar Shitrit (2):
>   virtio_pci: Fix admin virtqueue use-after-free after driver unbind
>   virtio_pci: Access the admin virtqueue only under its lock

Why is this "net" - looks like a virtio core patchset?

>  drivers/virtio/virtio_pci_common.c | 20 +++++++++++++++++---
>  drivers/virtio/virtio_pci_common.h |  2 +-
>  drivers/virtio/virtio_pci_modern.c | 23 +++++++++++++----------
>  3 files changed, 31 insertions(+), 14 deletions(-)
> 
> -- 
> 2.49.0
> 
