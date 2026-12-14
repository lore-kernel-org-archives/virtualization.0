Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797251750;
	b=IKD8g6e6uvj/dvxTlDdHI7iZ2IlT5LLV51nIkOEogtP3LAVlcyVd4FKIKHe5BZSIY1Gu
	 F0xRr5IA3YTOxZ3kdA1IhRiTf7JuoIsZLmq6BpYBBckGquixhEFnqftNAM5AMHeac0YC4
	 MILbALcnvYyILLtt4DXHvkeug8ch/2WbrswFi02ObtYiUgBlkz8S+fsIaJLV4Ztf0yLRK
	 9wyKov3kJmGjsAc8ni880/dlocMVEebrRpPbi+sglwQH5Gm7TfbhNS/4K0gekY2mfa42u
	 N2zcTjSN+4euWWRfrcfp+rYdiLnIRlVWwKFq/bPyhdmrKo3KrsbRJjUqo3rfneBBF6g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797251750;
	h=DMARC-Filter:DKIM-Signature:X-MC-Rep:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:In-Reply-To:X-Mimecast-Spam-Score:X-Mimecast-MFC-PROC-ID:
	 X-Mimecast-Originator:Content-Type:Content-Disposition;
	bh=C/x1ZO3i7Kbi+cwgE8aZUPdzz5jOwDL96PB2nliRcoY=;
	b=5EL4ebd2BZyeCgTPgaPLX9laRFZstEwfqsxAWfLDalDZZK5LBCGGF4My31MWQMe5jjTa
	 dJuYE5Zklft/KaUjYSCZU2zpVWXmlAJiwKxYL2rkCoA2IXHx7MgPsdjb2OqtypOFFOhZm
	 jLrE6iNgD0H67JIJPuAArp59BETuttX88V3bzy5Pp5wF4mNTcGsPMmtUwBzWoGYwVIIfC
	 Bs8o+iRyO1y84m0DYhREMuvPmZdj4ml/v4HbxFmRU8B4BTQDGh9fPr6k/Vrt62ZsJuKOO
	 3CDDNX0sW+fg+8d3wDL5wiINT9By6ZPWMTZhOubyGy7j7CxDDBxtaLeo1cwG+/s06kA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=FHSVgtkn;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7711B606A327
	for <virtualization@lists.linux.dev>; Mon, 14 Dec 2026 12:35:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7711B606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=FHSVgtkn
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797251749;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=C/x1ZO3i7Kbi+cwgE8aZUPdzz5jOwDL96PB2nliRcoY=;
	b=FHSVgtknoPqiMFYCmJSC8cM12FodGHufQxsXCvx7meguqFkt6VNmFko53YhC6P8yCq0qpZ
	gXWyAP0RJ5NzKM7DrIXquBKeTUG6Ie3aF6QUNKvDEVKRufzc1+ZK+89GygGgvvE9LXuqEH
	Sn7s/XjCdLCxWlaP0vDgdct0gWP8dG0=
X-MC-Rep: binary re single
Received: from mail-wm1-f69.google.com (mail-wm1-f69.google.com
 [209.85.128.69]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-356-G_FyfPhpPMq8VzvmKBq7pw-1; Mon, 14 Dec 2026 12:35:46 +0000
X-MC-Unique: G_FyfPhpPMq8VzvmKBq7pw-1
X-Mimecast-MFC-AGG-ID: G_FyfPhpPMq8VzvmKBq7pw_1797251746
Received: by mail-wm1-f69.google.com with SMTP id 5b1f17b1804b1-4994d67d0e3so23761185e9.2
        for <virtualization@lists.linux.dev>; Mon, 14 Dec 2026 04:35:46 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797251746; x=1797856546;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=C/x1ZO3i7Kbi+cwgE8aZUPdzz5jOwDL96PB2nliRcoY=;
        b=dzsIq74UYXLcQF4+fki0zdsG6FYFkAhVG1ofuPe4nT09/Ti4hLGMyH6tw1xMX5t9dV
         qjvDleh6vWqwgogQmVaXHPlvtjCC8lNQGeXKtBYJEGdd0Zm8PWs27yBlX8q/gWzKN9LH
         uUsDedFuzdBBSd0cLTuyX5LfBWD2IXci0n8Hg6oHhN1UNDvu+nZoEkW4lHvcl//pizyR
         f8aeUQy4t1b4E7SA5v7FPtqJrhriJFr8gzHcZJokIIp/3xOX+1iK4SZQgSrub3dSV6JU
         2KQOv1KYTTV9xLlqibMY0fvXfq/TU4bJqmVagNKFzrPPd5dQ/2ZbezS6tmdRYAoGuqH5
         0N3Q==
X-Forwarded-Encrypted: i=1; AL+hErHTWK1n2y3vuEP21nJpYEQH3cBQr5lEAXJViMtxofNiPmKvBdGHmiXsL6SonUD5UiPggF/DTFHfMucePXQq5w==@lists.linux.dev
X-Gm-Message-State: APuU4Z8PJsCczn8Q+tnwv8BEgME478Be7TG6sII2NayB1x0wl9SN5rQu
	VK/Z2jgPbz87S6cEIu7bixQz2g349AwOhZhxLZEo3wHKbOwuHmph8E/NG1B8VFJutgRnaBcUjqq
	rV4cksnBIc+hgTNRvHaC9YqNFWa1v3/W82iYwfu22/TIqj74eJ88R6pFR2exuVuYK1WjKwXzDX5
	pr
X-Gm-Gg: AZFdTZeHxFc55p3nO08jEXoVoYv4gYs/277wusn8s7yb0lA5x76BEOwA4z/V5HhRSk/
	1unweCOzxpW5sWOfk48wAwKRfDuBx3wsKx/LQYZ3mNCTgmXsmGpKrF9tIqo9EhzDF4/VXvl42EG
	FnwMiUu9hzvxfNQKGy+PKK/A2Y60SQDajTR9PsLMZxjIL4s2BwGrrnyXDVqVIbZJr6lnNdqewrh
	eKqaC7VSl5RiPFxkyBwgyb1tihKdXm4rMKPdIvpqLt6/bAMWZ6KpB3dmTBPbp8VQ3zIHuwYrMDr
	CHQVYVqqFa22jHf9z0Ne0yjvnTXMRKtPlwLPFI2lg40SRDNzXla5u/lWeg4VEA31n/Nt13/T7/Y
	/lSScELslXE3AnH1EqtVlM7T55k6VzxCB9WMh+lp6dA==
X-Received: by 2002:a05:600c:620a:b0:4bc:549a:d50 with SMTP id 5b1f17b1804b1-4bc549a0ec0mr75673795e9.17.1797251745621;
        Mon, 14 Dec 2026 04:35:45 -0800 (PST)
X-Received: by 2002:a05:600c:620a:b0:4bc:549a:d50 with SMTP id 5b1f17b1804b1-4bc549a0ec0mr75673415e9.17.1797251745108;
        Mon, 14 Dec 2026 04:35:45 -0800 (PST)
Received: from redhat.com ([2a0d:6fc0:150f:6100:c23f:506:dd23:b586])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc2a781f4asm255098045e9.6.2026.12.14.04.35.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 04:35:44 -0800 (PST)
Date: Mon, 14 Dec 2026 07:35:41 -0500
From: "Michael S. Tsirkin" <mst@redhat.com>
To: Stjepan Poljak <stjepan.poljak@gmail.com>
Cc: Jason Wang <jasowangio@gmail.com>,
	Eugenio =?iso-8859-1?Q?P=E9rez?= <eperezma@redhat.com>,
	Xuan Zhuo <xuanzhuo@linux.alibaba.com>,
	Jiri Pirko <jiri@resnulli.us>, Paolo Abeni <pabeni@redhat.com>,
	Karl Mehltretter <kmehltretter@gmail.com>,
	virtualization@lists.linux.dev, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] virtio: Remove debugfs entries when device_add() fails
Message-ID: <20261214073512-mutt-send-email-mst@kernel.org>
References: <20261130192040.1931044-1-stjepan.poljak@gmail.com>
 <20261214120535.786871-1-stjepan.poljak@gmail.com>
X-Mailing-List: virtualization@lists.linux.dev
List-Id: <virtualization.lists.linux.dev>
List-Post: <mailto:virtualization@lists.linux.dev>
List-Help: <mailto:virtualization+help@lists.linux.dev>
List-Subscribe: <mailto:virtualization+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:virtualization+unsubscribe@lists.linux.dev>
List-Owner: <mailto:virtualization+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
In-Reply-To: <20261214120535.786871-1-stjepan.poljak@gmail.com>
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: qGgkLYjw6LTvBRoDitBrpZHXqD3l95zgXdgxWAF-Jm8_1797251746
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

On Mon, Dec 14, 2026 at 01:05:33PM +0100, Stjepan Poljak wrote:
> On Mon, Nov 30, 2026 at 08:20:27PM +0100, Stjepan Poljak wrote:
> > register_virtio_device() creates the device's debugfs directory before
> > calling device_add(), but the device_add() error path does not remove
> > it.
> 
> Gentle ping on this one. It fixes a use-after-free through stale
> debugfs entries left behind on the device_add() failure path,
> reproduced with KASAN and fail-nth fault injection.
> 
> Happy to respin if anything needs changing.
> 
> Thanks,
> Stjepan

It's been like this for years so I think it can just
wait for the next release.
