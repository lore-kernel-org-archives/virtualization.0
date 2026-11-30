Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796062018;
	b=pKnD00o78vGKItgCH+8/8RF876jP0OSOQhgHmcThkCks89Zpy1oSh/ALGICLqavrXKXC
	 qTgrf38yKf5wRKrdDBlbPYJYodbIVYfdF0L7z4c7uVyJ0YrJxWHw0j0skOYn2ekuEHYwd
	 eIoz+D3zpicMJexsTIhchA1I52wdTRmcW8O6ZraQ3jfHa/K1rxvqNV6Bfz9C+Yv/X6sqb
	 ecdxkX20Y8MhdazoM/6QZ4498Ec92LplOcbH/Lk8G+6GBeGzetWzqqMYXmRPk5oB2VnZm
	 XXNdJiv951CaktnhSgiho8yFOf81dVCRYs5c2zPB4YFRjzECKQufDos4qt1Al6QPGFg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796062018;
	h=DMARC-Filter:DKIM-Signature:X-MC-Rep:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:In-Reply-To:X-Mimecast-Spam-Score:X-Mimecast-MFC-PROC-ID:
	 X-Mimecast-Originator:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding;
	bh=KGKf7JaGiRbQqD1EcR8xlO9vDcDFflQyHBH7lqmoZHM=;
	b=PVB5Gbqy5Sn+auORU+khNZzdiaSrXJVj8lpaeRVfLTuPSkgjX+RGynUiBWEmsVKVvPCk
	 8N3OeRLpfMKGT+AuAtXuOUX+0BUJkjyffLfn3sZQfbt2P+ygDHHmg3QRXUVlvmr6sdpo4
	 bPE3vy6kRCqLDk783x0b5D95O//eebU91fFjvQpWLE1o3eJWxPnDR5d65EmBRZxixCqKl
	 vlpxY+ckwcLuI3zRYy2qgjqx8cCJ5NHQWqDoIsjVxXnlmO4Sd0W3fkyLtTyC3/3PbO/uT
	 k3xUQ89qMCc7tJzKY9TOU1Z5ZTC11uzGtME/QR6b1lQfg91FGEN7nw5NB5ijV/qUx8Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b="hEbba/QC";
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D4841606A325
	for <virtualization@lists.linux.dev>; Mon, 30 Nov 2026 18:06:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D4841606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=hEbba/QC
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796062017;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=KGKf7JaGiRbQqD1EcR8xlO9vDcDFflQyHBH7lqmoZHM=;
	b=hEbba/QC9nCRkeyP5e5ml/fYG3nhCk3L7HbNfVqao9JYcEefOoroxOTXEUYt5AzONFWLgo
	4OkjLFi5IGI2MOg5N40bFQnHjlzXat9MUgho7elXqH+mxEcmWQxGxZ3uaxrOrRwR3YVfPl
	RsyDN1hJq3CdFhtCnaSMMf5kjS2mIhw=
X-MC-Rep: binary re single
Received: from mail-wr1-f69.google.com (mail-wr1-f69.google.com
 [209.85.221.69]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-647-R1sQlIhENCWmzCcFckEBXg-1; Mon, 30 Nov 2026 18:06:54 +0000
X-MC-Unique: R1sQlIhENCWmzCcFckEBXg-1
X-Mimecast-MFC-AGG-ID: R1sQlIhENCWmzCcFckEBXg_1796062013
Received: by mail-wr1-f69.google.com with SMTP id ffacd0b85a97d-48e0af48c18so6551552f8f.2
        for <virtualization@lists.linux.dev>; Mon, 30 Nov 2026 10:06:53 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796062013; x=1796666813;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=KGKf7JaGiRbQqD1EcR8xlO9vDcDFflQyHBH7lqmoZHM=;
        b=Zf64/Zqxf/trkEcUz0cNOJaytsoVomxBA6+brKSTic2OJxhtbDm8eYT8N8eGDP6lkG
         RrDhRpHenHfLpWU3qOtZXF+4j5J0oNMfmI8NKCeewT5eopxf99dyT9auLPtkfMnK7UTI
         lneopVPSQ3vlI9b7KWlKWDVIvcS60vjFCtfPTh3nqDKoSXu1yAmNAFh5nsMGr0e2sd3a
         bdu2AsQQfWdKCTn9Fd97eppYO7cA9ljzK8dlPL0b5UzHhlsTtOMdmFTR9vcNt7woCVtL
         yhQ9xT7pzV0iOLEyEaGHb96SK9a0q+TUldDucXHA0ybJi5gehknqG8hEZ3hbiwUTFVra
         J2uA==
X-Forwarded-Encrypted: i=1; AL+hErFBcC5rGauh0KeM2S55WcEGVYb/Hhpo1L/kgQoHtYzhPp7Hhfi9DGY3/id2612Di+autpmlM1Lzt5b4AIJKqw==@lists.linux.dev
X-Gm-Message-State: APuU4Z9vRtweBS66nelB5r/u3Ez5j9bO+6iPyxosa2u5hyqgcHnLDI10
	Kji98Ck1aneCwEZiFIdmJ9az/tOc8gpSW8wIQvNXjQYbVDf6C7Q7SAHhh5YWQFvuzkrsSWfx275
	Zp1Vw345DG17iXQlYe+rFdFrHDSV1tdXURLHq9foS77GS7+cmosCAETizc0Gdjrm2bBBw
X-Gm-Gg: AZFdTZeTiklfBUoQntZ9/QpexiD+3UtSLStyZI8lBT8p8IaUfr665EBhefbCvxfyDTk
	OHWHh8VAF7QbyEQlAiJ3cyiDZHvX8ZWd+hBrsHfioM2dj2ExPZuKleQJKVKz9znD9nNdc+mNgNZ
	ZZwIe5c5xY2Sp7y58ANNb2yyViKC0OQuEafKfk5xJjB/xppdbPTdMrZUZInCMRi0XXpvLgrZX96
	pQGP8QCT6koMgwAckoa39Sufj7xV/4QEfGF0ZDswR7bHNa+NjTrRQ9ZSwpiBhXY9VpLdlRV72/W
	honXteFk0st1ZNkd783njMIHOZ6SqFXkGiS9bfh/3agTDc7Gox4aZRwbO3Cf5p9lh0eHM6LuDvz
	39x7xN9VPSGlOlorOz+yLRA2akZLFrF+qoUTOzx/qpDA=
X-Received: by 2002:a05:6000:26ca:b0:4a6:4687:2ce9 with SMTP id ffacd0b85a97d-4abad5ac73dmr66911759f8f.4.1796062012724;
        Mon, 30 Nov 2026 10:06:52 -0800 (PST)
X-Received: by 2002:a05:6000:26ca:b0:4a6:4687:2ce9 with SMTP id ffacd0b85a97d-4abad5ac73dmr66911669f8f.4.1796062012105;
        Mon, 30 Nov 2026 10:06:52 -0800 (PST)
Received: from redhat.com ([2a0d:6fc0:1529:2e00:86ec:bef7:c309:ba1f])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab65cb4341sm65367744f8f.4.2026.11.30.10.06.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 10:06:51 -0800 (PST)
Date: Mon, 30 Nov 2026 13:06:47 -0500
From: "Michael S. Tsirkin" <mst@redhat.com>
To: Uwe =?iso-8859-1?Q?Kleine-K=F6nig?= <u.kleine-koenig@baylibre.com>
Cc: Linus Torvalds <torvalds@linux-foundation.org>, kvm@vger.kernel.org,
	virtualization@lists.linux-foundation.org, netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org, david@kernel.org,
	elb12345@hotmail.co.uk, eperezma@redhat.com, francesco@valla.it,
	gubin@cmss.chinamobile.com, jasowangio@gmail.com,
	jhubbard@nvidia.com, karthiproffesional@gmail.com,
	michael.christie@oracle.com, oss.patchbox@gmail.com,
	sashiko-bot@kernel.org, shakeel.butt@linux.dev,
	shunsheng1218@gmail.com, stjepan.poljak@gmail.com,
	syzbot+0f659760bac1ecb01812@syzkaller.appspotmail.com,
	virtualization@lists.linux.dev, yigejiang86@gmail.com,
	zhaimingbing@cmss.chinamobile.com, zhaoguohan@kylinos.cn
Subject: Re: [GIT PULL] vhost,virtio: fixes, tests
Message-ID: <20261130130622-mutt-send-email-mst@kernel.org>
References: <20261130105008-mutt-send-email-mst@kernel.org>
 <aw20CBoztBUHo2O-@monoceros>
X-Mailing-List: virtualization@lists.linux.dev
List-Id: <virtualization.lists.linux.dev>
List-Post: <mailto:virtualization@lists.linux.dev>
List-Help: <mailto:virtualization+help@lists.linux.dev>
List-Subscribe: <mailto:virtualization+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:virtualization+unsubscribe@lists.linux.dev>
List-Owner: <mailto:virtualization+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
In-Reply-To: <aw20CBoztBUHo2O-@monoceros>
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: CRAPAefyK3qTBLOHWdvI_2FjJCDEA6hcILohIvWGXRk_1796062013
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit

On Mon, Nov 30, 2026 at 06:40:29PM +0100, Uwe Kleine-König wrote:
> Hello,
> 
> On Mon, Nov 30, 2026 at 10:50:08AM -0500, Michael S. Tsirkin wrote:
> > Sadly, a bunch of issues still left. Working on testing and merging.
> > Notably vduse is still borken, and v3 of a fix just landed in my
> > inbox today (/facepalm). Doesn't seem prudent to rush it in, though.
> > [...]
> > Uwe Kleine-König (The Capable Hub) (1):
> >       virtio-pci: Drop inclusion of <linux/mod_devicetable.h>
> 
> While I appreciate that my patch goes in, I'd expected it to be merge
> window material and not go in this late in the stabilization phase. So
> if you respin before Linus pulls for further fixes, feel free to drop my
> patch. (But then please schedule it for the next merge window :-)
> 
> Best regards
> Uwe

This?
      virtio-pci: Drop inclusion of <linux/mod_devicetable.h>

It's trivial, I don't think it matters.

-- 
MST
