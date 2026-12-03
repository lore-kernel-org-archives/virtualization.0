Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796297738;
	b=Y1Oin6+KnFNKwVPQ+me7LUZxQS6MxuosjGOdKGhzMbmZCz+k/xnOCLszGqZc/94QDng8
	 TOJ9D1CjTnRbwEf5G++FDH7VPMq+YvwxKeXg34EFbw2NjqYnCSmllSJATRSXueYi8EqG/
	 BbnxQ/v5opNyeRKIWA9KHmzR74MMKzu6JSVVVNuTf1/CN7niNEZQDFsJ2PtuVSY//kwU7
	 m8tCnZxpGYinX9SZ0yJqonnAd34dFAU4UQ6Cwwhcke83QjCniUZiGsvZNRUlTcYHkYMgA
	 qJD8Rh9kIaCMlYLwttQZYQ9E0KK3umyELd/Bq7z3TpSW38Sl+E5W8WFA6gYIZ9BfEaw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796297738;
	h=DMARC-Filter:DKIM-Signature:X-MC-Rep:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:In-Reply-To:X-Mimecast-Spam-Score:X-Mimecast-MFC-PROC-ID:
	 X-Mimecast-Originator:Content-Type:Content-Disposition;
	bh=FwTOH/1icgOly+Z7dizkxs1PpE49nlTDOXayGW08KL8=;
	b=NUCJlBrRzwifSJCCaV0M2NxejA3L2nK50E225BBN0sUAzQG362th/KzB5jmsFLHXtVtE
	 MAfSUOWu6AR9KghQ8nKxXg666J/rux9vKXIqwN289GNxLNIMyaM/0r6vBCB57N0Wn5Ijq
	 Tj8MLyropY7mXHqyqkhi7z6WX9u7PcpggbMoGOgR4qnYtAUi3YMc6dsLLHV5GKHu0viUX
	 61VIw9MnOlGwBpq/lgnwhwvqBuOBJH5aky29XkMnx7o3HkXBMGTF872BqxPnvVTVUIMir
	 x1CJHIffWSElQVdRgSXJkPL3gjHBkMEZfNNOxywhAWYZXXRLpOYzzqAiS7fH4AeyoLQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Flr6k0Kc;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AC7F6606A33D
	for <virtualization@lists.linux.dev>; Thu,  3 Dec 2026 11:35:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AC7F6606A33D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Flr6k0Kc
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796297736;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=FwTOH/1icgOly+Z7dizkxs1PpE49nlTDOXayGW08KL8=;
	b=Flr6k0KcRYwnm2dPSs2owe1oKcjCl4Bn/CyfmxZwjP4loMhXDXhV+wr0fwcM4rzhuPHLPw
	OY08fC3Wmx2b3NgLPbbQb5S2yZi2ngszNqgfQeKnAf3geldCwsVIrrJ+s0vz4nyXrZ3KIV
	pk8ggtjDP1KZG0dfOMc3dvzeT/ftLXE=
X-MC-Rep: binary re single
Received: from mail-wr1-f69.google.com (mail-wr1-f69.google.com
 [209.85.221.69]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-518-5i9qEnHqPV6DDHDdlZqPEw-1; Thu, 3 Dec 2026 11:35:33 +0000
X-MC-Unique: 5i9qEnHqPV6DDHDdlZqPEw-1
X-Mimecast-MFC-AGG-ID: 5i9qEnHqPV6DDHDdlZqPEw_1796297732
Received: by mail-wr1-f69.google.com with SMTP id ffacd0b85a97d-48e4d1e29f3so12006764f8f.3
        for <virtualization@lists.linux.dev>; Thu, 03 Dec 2026 03:35:32 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796297732; x=1796902532;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=FwTOH/1icgOly+Z7dizkxs1PpE49nlTDOXayGW08KL8=;
        b=cpfaPY/w5LTflu5RLH92D3l6SVxofYKmqCP+XMKXj8v7g4zuBnoMuh5b1pawnJGHj7
         zRVeUF6IbKEU3MFK2VWJ21u5DGxdQCfeIvL/huHTd4FZORLHKh4Vau+Mfcngv6R1Bppv
         Wqxrw/bEBsXZDpI+Dv0J65KJVLztbZXFXwIrCTyBASW/YRfpGr9mBQrRyTBeWbuOEpIl
         /dlbIG+TMKLKrIYZ33f/2uq2uMV2NIKGwg9vuA581v/pVVonWuv1UtFA7DCfOCHJELY0
         SArkuUgw6NTOBZBCIJaDjfQEBGgY6yddiogBHXPGwsvA+n8I/AfgvNf4Wwk0rMRmiAlU
         A1vA==
X-Forwarded-Encrypted: i=1; AL+hErG6Ypsobm7hPd1bk/rbB/Pc3KbX3gcgWlFunvwv1Gml3MdpawpA5sK+HZ3BUJUjeDZg8VRgnvQYHzjMAmfrrg==@lists.linux.dev
X-Gm-Message-State: APuU4Z/9ID3yErHWFvvk3mBguQ/N5ogTtmFmesFYDRyI7HSb/n3r5Iv5
	dIMcw+5WuyZE6/eaC2hJqUXUabiiptjJB7mY1lCxDKVoNa11p8Viv/aMdyDbFbKyH+h50vg1QUE
	24H5aVTIKJUw9UkbvAHzb3uIdBRttJNIcp70AQB1GgeIw/t6CLfNrp2KjSe1N0bzZbqDA
X-Gm-Gg: AZFdTZd5jycO0AO8azg2jtbmR1WXX9K06TPkRcXwVUhUHiPbyeuB95K8Ti+1CLFddbC
	aHFVmMyARU20ezP4hp7Nd47jgSZBxcCzIUKoIzukGCJwcMy5RsrffohH/8NcG7VCcRnU1c7osCv
	BDTORRMLy+LG0uKKuwa77W0rx6I08VfD3uPmvq4+KhL7XuGj/tgslntdvlUOkuG2GjGRXn1YF+s
	1OfhuaRmQDcgLh9rcglTW1R3hWOgGttRxzv3wAFV8ZslFXCW4gGpLAKqLFP2HtqlLMagktpc9Xg
	Kbb0niiOyxFol501Zevz4FhBSr3WIFWWtgwWLVvDJ6G/RmYVjPnlq9VMXAjwWD003bODfS/IjzB
	GheFqHDN5cT3BFM/qnkFNQnxN2oqx+HxeBfqM6/PGhg==
X-Received: by 2002:a05:6000:26ce:b0:4ac:2194:755a with SMTP id ffacd0b85a97d-4c934096675mr16735332f8f.41.1796297731778;
        Thu, 03 Dec 2026 03:35:31 -0800 (PST)
X-Received: by 2002:a05:6000:26ce:b0:4ac:2194:755a with SMTP id ffacd0b85a97d-4c934096675mr16735263f8f.41.1796297731174;
        Thu, 03 Dec 2026 03:35:31 -0800 (PST)
Received: from redhat.com ([2a0d:6fc0:153a:4c00:6468:7acf:febf:a046])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6a67f204sm104975835f8f.21.2026.12.03.03.35.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 03:35:30 -0800 (PST)
Date: Thu, 3 Dec 2026 06:35:27 -0500
From: "Michael S. Tsirkin" <mst@redhat.com>
To: Seonghyeon Lim <forfortuna@naver.com>
Cc: Harald Mommer <harald.mommer@oss.qualcomm.com>,
	Matias Ezequiel Vara Larsen <mvaralar@redhat.com>,
	Marc Kleine-Budde <mkl@pengutronix.de>,
	Vincent Mailhol <mailhol@kernel.org>,
	Mikhail Golubev-Ciuchea <mikhail.golubev-ciuchea@oss.qualcomm.com>,
	Francesco Valla <francesco@valla.it>,
	virtualization@lists.linux.dev, linux-can@vger.kernel.org,
	linux-kernel@vger.kernel.org, Jason Wang <jasowangio@gmail.com>,
	stable@vger.kernel.org
Subject: Re: [PATCH v2 2/2] can: virtio: fix virtqueue use before DRIVER_OK
Message-ID: <20261203063458-mutt-send-email-mst@kernel.org>
References: <20261120-virtio-can-ready-v2-0-0defda2af8cb@naver.com>
 <20261120-virtio-can-ready-v2-2-0defda2af8cb@naver.com>
 <20261203033538-mutt-send-email-mst@kernel.org>
 <b03b7612b0387b80fbf979683d8e62fe@cweb004.nm>
X-Mailing-List: virtualization@lists.linux.dev
List-Id: <virtualization.lists.linux.dev>
List-Post: <mailto:virtualization@lists.linux.dev>
List-Help: <mailto:virtualization+help@lists.linux.dev>
List-Subscribe: <mailto:virtualization+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:virtualization+unsubscribe@lists.linux.dev>
List-Owner: <mailto:virtualization+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
In-Reply-To: <b03b7612b0387b80fbf979683d8e62fe@cweb004.nm>
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: autfenRfJQdAsi4i9ybLgEEqNG48zU1zxhqASlVIhPU_1796297732
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

On Thu, Dec 03, 2026 at 08:19:27PM +0900, Seonghyeon Lim wrote:
> On Thu, Dec 03, 2026 at 03:35:38AM -0500, Michael S. Tsirkin wrote:
> > > +   virtio_device_ready(vdev);
> > > +
> > >     virtio_can_populate_rx_vq(vdev);
> > >
> > >     err = register_virtio_can_dev(dev);
> >
> > But this means device is now enabled on register failure.
> > You have to reset it on failure then.
> 
> The failure path already does that: when register_virtio_can_dev()
> fails, probe calls virtio_can_del_vq(), which starts with
> virtio_reset_device() before deleting the virtqueues. The same goes for
> restore when virtio_can_open() fails.
> 
> I can add a note about this to the commit message if you'd like.
> 
> Thanks,
> Seonghyeon


Ah, right. No, no need I think.

-- 
MST
