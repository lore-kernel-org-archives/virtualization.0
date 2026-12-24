Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798153176;
	b=HunCF4zSyEqpIhGBMMNO8+JEfCoyES9BEmaUg3Zav/Q5w8smysSlQKJdpHHLHZtU6Vi9
	 mNjn9a1Xbo9y6dK3YxLefPPU5vaJk2EsWr5T0UW1U0NP81YeDLhFch/mKvX6olgJYNcqA
	 AekeCvTig5kkicswlMvEQrLeC6iqAJ8rhM5mdCqlwXeVICeJDjdPgMm4fh8hD5q46I1At
	 CTqJ+bTuH31K7hcH3i1ex0uLignJvwrTffc/DlE1w8KB+5DcdCSSpb+Ho7TY48QTckhLb
	 Jzzj6LitgpCypVTWYKy5FkgTp4rygQ61jywceyXAaTmHWj37fXdoPHTWxcBlL2dddlQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798153176;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:In-Reply-To:X-Mimecast-Spam-Score:X-Mimecast-MFC-PROC-ID:
	 X-Mimecast-Originator:Content-Type:Content-Disposition;
	bh=46WdM4Qw1/QrKaxVNZLxEBbfpVskEFGU8MyON6x6qhI=;
	b=jbmBD8C8c5YrtO85t7zbJR9CKFzBxmZB7zpMnQKDD96W6PWPozUkwxnTukAq0VzSC4K4
	 BTdKEx10SXAaj6yit//NpiNphf1AW8JTIw3Fg87BE5Vz2LHjP3vuPQbwUJ7HW69Fks/nT
	 8qvm2IAJ7aFsuYVA4eI3WaVoVRFDqD7La8+LY55KuuS/zHV3bfeFQHUfzNLhwQabtXkth
	 7Dv7DL/fAsLzxsrvnvDklWld7APia9YdGyAHfXNdtlNquH7yQ8o6gAfmMQt/xZnv1lPFm
	 N75I17vfexvLS4S5zEEtlQ6Nhh6v/mwS3rVjK13fl51EMTtjjm2zgNPL2Y9U4G3epeQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=dYXYH8qY;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ED778606A31A
	for <virtualization@lists.linux.dev>; Thu, 24 Dec 2026 22:59:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ED778606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=dYXYH8qY
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1798153174;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=46WdM4Qw1/QrKaxVNZLxEBbfpVskEFGU8MyON6x6qhI=;
	b=dYXYH8qYip6cSpy4E1oZPM6I0gkAv3ZBSm65sc/5cCwKNgPu3oTXpTpn6FV5Lwj5uPG4xl
	UoRSbuQ6WqHUM7P/54rKM43nqMp3eaiQhP95jXbvE5MnM9RFn8hTuJBHS+KqBGz6HsjiGh
	S882uUzVkbBJTYUpZTST0lxVNlyN1AI=
Received: from mail-wr1-f72.google.com (mail-wr1-f72.google.com
 [209.85.221.72]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-324-A6wq48HvNimCrkk_EwBVyQ-1; Thu, 24 Dec 2026 22:59:33 +0000
X-MC-Unique: A6wq48HvNimCrkk_EwBVyQ-1
X-Mimecast-MFC-AGG-ID: A6wq48HvNimCrkk_EwBVyQ_1798153172
Received: by mail-wr1-f72.google.com with SMTP id ffacd0b85a97d-4efeee02543so1944828f8f.1
        for <virtualization@lists.linux.dev>; Thu, 24 Dec 2026 14:59:33 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798153172; x=1798757972;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=46WdM4Qw1/QrKaxVNZLxEBbfpVskEFGU8MyON6x6qhI=;
        b=p4v2sY6gTwMw+kLOp/sOBTSMO6P2/qQrrV7gBcF2V16+yv1aOtFkvVeTvV4nkQIIis
         DgDrvgxgFLo5HnBrWZp1l4oMDbs/KboVll2xC/0MAR8lHF5j1KZtV6lWR5GmdfbQoDaf
         SMK0JqZ2rIvWqLuM60JrEj1ttaiuJk6PlriVPLUmdzhTPFxnsguVQdxo2wEFu9gJUIRW
         3Pgz7M1w4sZMXWv8ERucKr5ibVrH5lgVfhNJYXYNkvCzNq3S/AaFUak2p1XFHwU6T9g6
         Lgbaaz1mP99iURH5uelb4R8jgdSNJJI7a6YtZB/YSarZPt4X9SdgX6zz8h5PLhMyzTD1
         Lhnw==
X-Forwarded-Encrypted: i=1; AL+hErHKZMzjS+PgQQLh8ZHqG1IkfvvqtbX5xE9GjQtCzq2uPvTPcanHF1OuVqgMZuQnlMqh0yQYBxumgrtt/yy8qQ==@lists.linux.dev
X-Gm-Message-State: AB4q+uFkHWr8CZpIXU6HlgYeV6mE3g6jrhI8JDebeeWhqvPBLUUE1UGM
	Mwcmcd+z+mCMIK3znMy6zA1CNYgN4dEo0+M2at+tg1p1PgrtiwJOu6UIFrXo9CW9V6g2XpyjGuR
	RrNxzzlJUEWOLR2O+scwm6Hk/Cb8VmsTXV6MhX80lkhwTX6GBy3horUhl3gjHLFFTsbFv
X-Gm-Gg: AZFdTZcaTG2XQtPQdxh7EkMVg2P1IHTy6gdyhudiRddN+LlGdRLZDAkZGcPNRtqo5Gg
	pZ+0N5IZLOP/plH2TKPtJ5zI2L2wASFJYHDEZLRbvQA86RUvHMzzRNiziyEeQpbKlQr7y1RjsGe
	w7r4+uVmoWxeMWOFTAneDA3iEP4KmUhR+0PAmXVFvzyV9kQD9sRUuih4Rw1EhlAjokyv+aENBvE
	xCGiDVwOTfrmAXEQ6kEbdA6o7MTMvoBOl0f/rZQzx1MjTWRyO1XhUrKObtxgSXigzXdKXaz3UnV
	4GWS++LQS2xgBXwc4o43UuXU6PLKqd4NAzHF0QoF6+/Kmfj7agBK0gXvIawxXxAUd7fkUMPXRgA
	Yj3DQUhbgPk9K/24eCUIUO0q9GS9Eos/nVMX07dx4Js/bMu6byfV7Tg==
X-Received: by 2002:a05:6000:4313:b0:4ef:7564:2785 with SMTP id ffacd0b85a97d-4f00e1e75ffmr20242724f8f.54.1798153171975;
        Thu, 24 Dec 2026 14:59:31 -0800 (PST)
X-Received: by 2002:a05:6000:4313:b0:4ef:7564:2785 with SMTP id ffacd0b85a97d-4f00e1e75ffmr20242697f8f.54.1798153171456;
        Thu, 24 Dec 2026 14:59:31 -0800 (PST)
Received: from redhat.com ([2a0d:6fc0:1503:5600:8d78:c0aa:572c:214a])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f01653ea71sm20465732f8f.13.2026.12.24.14.59.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 14:59:30 -0800 (PST)
Date: Thu, 24 Dec 2026 17:59:28 -0500
From: "Michael S. Tsirkin" <mst@redhat.com>
To: Mingshu Liu <17868388227@163.com>
Cc: jasowangio@gmail.com, eperezma@redhat.com, netdev@vger.kernel.org,
	virtualization@lists.linux.dev, xuanzhuo@linux.alibaba.com,
	linux-kernel@vger.kernel.org, stable@vger.kernel.org,
	byu@xidian.edu.cn, Mingshu Liu <26031212613@stu.xidian.edu.cn>
Subject: Re: [PATCH] virtio-net: ignore announce requests without
 GUEST_ANNOUNCE
Message-ID: <20261224175623-mutt-send-email-mst@kernel.org>
References: <20261224154417.75606-1-17868388227@163.com>
X-Mailing-List: virtualization@lists.linux.dev
List-Id: <virtualization.lists.linux.dev>
List-Post: <mailto:virtualization@lists.linux.dev>
List-Help: <mailto:virtualization+help@lists.linux.dev>
List-Subscribe: <mailto:virtualization+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:virtualization+unsubscribe@lists.linux.dev>
List-Owner: <mailto:virtualization+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
In-Reply-To: <20261224154417.75606-1-17868388227@163.com>
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: lzGLRr4eXAnNREyPIRtYVeeCsXXl45cJNMO8n65lbFU_1798153172
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

On Thu, Dec 24, 2026 at 11:44:17PM +0800, Mingshu Liu wrote:
> From: Mingshu Liu <26031212613@stu.xidian.edu.cn>
> 
> virtnet_config_changed_work() treats VIRTIO_NET_S_ANNOUNCE as a request
> to send gratuitous packets and to acknowledge the request on the
> control virtqueue. The acknowledgment is sent through
> virtnet_ack_link_announce(), which calls virtnet_send_command(). That
> path hits BUG_ON(!VIRTIO_NET_F_CTRL_VQ) when the control virtqueue was
> not negotiated.
> 
> The driver already rejects a device that offers
> VIRTIO_NET_F_GUEST_ANNOUNCE without VIRTIO_NET_F_CTRL_VQ. It does not
> check the feature before acting on the status bit. A device that
> offers VIRTIO_NET_F_STATUS, does not offer GUEST_ANNOUNCE or CTRL_VQ,
> and sets VIRTIO_NET_S_ANNOUNCE in config space therefore reaches
> virtnet_send_command() and oopses. The same path is present on
> mainline.
> 
> One observed configuration is a device with MAC, MRG_RXBUF, STATUS and
> GUEST_CSUM, and with status set to 0xaa. That value has
> VIRTIO_NET_S_ANNOUNCE set. On mainline the failing path is
> virtnet_config_changed_work() -> virtnet_ack_link_announce() ->
> virtnet_send_command() -> virtnet_send_command_reply(), which hits
> BUG_ON(!VIRTIO_NET_F_CTRL_VQ).
> 
> The BUG_ON executes ud2 and oopses in the events workqueue running
> virtnet_config_changed_work(). This happens while the guest is
> bringing the interface up. A malicious device can therefore oops the
> guest, and panic it if panic_on_oops is set. This is a denial of
> service.
> 
> The virtio specification allows the device to request an announcement
> only after the driver has negotiated VIRTIO_NET_F_GUEST_ANNOUNCE, and
> that feature depends on VIRTIO_NET_F_CTRL_VQ. Ignore the status bit
> unless GUEST_ANNOUNCE was negotiated. Link status continues to be
> handled as before.

The real problem is that accessing the status bit unconditionally
means device can't use it for something else.

But please rewrite commit log not to be so verbose.

For example how is it relevant that status is 0xaa or that
MRG_RXBUF is set? It's not.


Post that, and I'll ack.


> Fixes: 586d17c5a01b ("virtio-net: send gratuitous packets when needed")
> Cc: Bin Yu <byu@xidian.edu.cn>
> Cc: stable@vger.kernel.org

And yes it is best to backport to stable simply because otherwise
it is harder to use this.

> Signed-off-by: Mingshu Liu <26031212613@stu.xidian.edu.cn>
> ---
>  drivers/net/virtio_net.c | 3 ++-
>  1 file changed, 2 insertions(+), 1 deletion(-)
> 
> diff --git a/drivers/net/virtio_net.c b/drivers/net/virtio_net.c
> index 5eef2c3..0e4e9f4 100644
> --- a/drivers/net/virtio_net.c
> +++ b/drivers/net/virtio_net.c
> @@ -6369,7 +6369,8 @@ static void virtnet_config_changed_work(struct work_struct *work)
>  				 struct virtio_net_config, status, &v) < 0)
>  		return;
>  
> -	if (v & VIRTIO_NET_S_ANNOUNCE) {
> +	if ((v & VIRTIO_NET_S_ANNOUNCE) &&
> +	    virtio_has_feature(vi->vdev, VIRTIO_NET_F_GUEST_ANNOUNCE)) {
>  		netdev_notify_peers(vi->dev);
>  		virtnet_ack_link_announce(vi);
>  	}
> -- 
> 2.34.1
