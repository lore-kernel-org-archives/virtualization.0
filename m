Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.159
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797033198;
	b=IKYAER5jy0dCYTbux+Wxj21qINurVNXhqBj0I3QJckyKsQTq8buMXldC6OBXfBNJHIvb
	 uZ73s8iEx3yXNc/aNQTFyIY4StC5OpLnM7yJlOhiaa1d+W8OrqPdQQGNAqaTlSouUGtbi
	 vsnL5uKD5z67I1lblvqgg7iTmcn9CBFvVBH5fiqLqNHsT+UvBSHKwvWhhrvuep3g7WJFS
	 Nso4zBUOAyFtd0j+8CkO3RJ24oKIXT/Uj0dwtcCtETGwx2SthYQkeHCPs6tXY46T43Z+E
	 mbUsaqPGEbZyjb5hJxLvscQSz+en8pgXe01N3BMqZi7Hbg/pviOqAl8QG9+ac0rHyPA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797033198;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:Date:From:To:Cc:Subject:Message-ID:In-Reply-To:References:
	 X-Mailer:MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=PhApvbzqGgB8UdNyiKfZbiNsZOnZYcSeYzlS7SnMb6w=;
	b=W5oJVgGwhGDCARZSWxFrHzLiWuH5b9e9TM6v0utUG/Dw2SrC49WSVtKa61YISheFc6WT
	 MNBvUqneF1HCUEG+XwOzGm43wp7LvT4RBSTtm61J8WCXkg3ovCs8YsttH48915wja+neT
	 cKkB5NjCZdTlMrCi4Ni2HLNKQ/Y2kNbAbxW9EkiuT5w+oyWecIKBpCGvUKmxDKkbyhzJV
	 sdZ7rngzuhrFt3wMfHjESmCS5yEsztZ4/igJk/noR/Lo7tYiQxUWA1VzMHPpUGW3FexFo
	 qB5KxUg4Xia+m/454Cb1mM7v3Pl8X1C/xqoLxosEdhNzYQt1yj5OYoMtW+eHnE+WDnw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=shazbot.org;
	spf=pass smtp.mailfrom=shazbot.org;
	dkim=pass header.d=shazbot.org header.i=@shazbot.org header.a=rsa-sha256 header.s=fm3 header.b="KX/PPL5/";
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=pXweVhgG;
	arc=none smtp.remote-ip=202.12.124.159
Received: from fhigh-b8-smtp.messagingengine.com (fhigh-b8-smtp.messagingengine.com [202.12.124.159])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 47C5B606A31D
	for <virtualization@lists.linux.dev>; Fri, 11 Dec 2026 23:53:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 47C5B606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=shazbot.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=shazbot.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=shazbot.org header.i=@shazbot.org header.a=rsa-sha256 header.s=fm3 header.b=KX/PPL5/;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=pXweVhgG
Received: from phl-compute-03.internal (phl-compute-03.internal [10.202.2.43])
	by mailfhigh.stl.internal (Postfix) with ESMTP id 726FB7A0336
	for <virtualization@lists.linux.dev>; Fri, 11 Dec 2026 18:53:16 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
  by phl-compute-03.internal (MEProxy); Fri, 11 Dec 2026 18:53:16 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=shazbot.org; h=
	cc:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm3; t=1797033195;
	 x=1797119595; bh=PhApvbzqGgB8UdNyiKfZbiNsZOnZYcSeYzlS7SnMb6w=; b=
	KX/PPL5/vpPP+PKAu8kSfzD1q8YZYhJxmCtwVTCqNGHv9d0UdjWprmBQhKSn1vLc
	bd/NF+H3lGhuG/732YFaBvVPJTZpU1IlGIDkoy7Gnpc0jMSrtdnrbQ5OelrrgIip
	t1o7QrDJKfTAqFsokdsPE0uCAdnkNjHH8/pN2tXW97iwA+cyVddNhl9SOkLaINAZ
	z4tH/50xrGkmNsOFG3Zc0v4tQn+JVJLw6qHnDNO2IFr+iFs//r/RgZkmQFck0kWw
	Fsu+SruexNGA7fKvLAYxi6YBIfq11H3EbtGaX3869fMIBCu1nNW7OYS5nyKKZpMJ
	PGrxvMv1F2vsQ8MRRzTrjA==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1797033195; x=
	1797119595; bh=PhApvbzqGgB8UdNyiKfZbiNsZOnZYcSeYzlS7SnMb6w=; b=p
	XweVhgGfxfXV/izqf5jGygV4UbgME8AYLPgJR64Vn3Ilw1FVYes/in3FZsUVDXnm
	po6HjV+WLBry5g0kIfX/wxG2lpDwcRqsGvnymA4bAHd+WHC3g/DvzvhnEMAxhAl1
	5y5Fm8+fA4HUvx+sWBce9qsxfnxctXCHlt5GAaUnI8oQuE+UxW2k4NBSc30vOgj2
	ikY02AN+Zy36Pk85gmj6EqdVrzs93ZU4vGRQJkcPdPQyiH1l5/d9TUP7hVddxZ5A
	fcyEQiiFOZ4HNFbWWI5ww6AB3nSF4JK3H8zgsZZW0tmwP+vLTrIXAL9jNRFLwrJ9
	sTocJ8scwGTqoFWAjg4GQ==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=shazbot.org a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797033195; d=shazbot.org;
	mf=PGFsZXhAc2hhemJvdC5vcmc+;
	rt=PHZpcnR1YWxpemF0aW9uQGxpc3RzLmxpbnV4LmRldj4=;
	s=fm3:rsa-sha256:U9Mer1mG7fVIPBjoLpT8GYCpX3tcNcWiqd7zUMFUMQ1aX+g
	UBDpw+tiQtrHkAC5eyYYIOO7wMCzu31SWf9miUjvNEhveGmdW4GU0jMpfBgHeomw
	KlQIkvpEsuJiQfMoc3ICMKf00KU+F1PxXdr7gzFaiLf1XEDaAtUvl+aHRmty2U2O
	BGw1g9DytNqEtwCU9r8yjGHIk1zjeqU/sNKTnu3TcOdx2epBbSctSbct07eyzjw+
	w5sjCo90bSbjoVWQ/+X/9NwYGQtZKX1f3nqa9qvQs+4qRoNl7JXLN35qpRveaMCu
	iQNpyuwspvLEyDaalwSMLNAHAw1YlUGxzsiVsYw==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:iiooIFkzJwUctPpxUIPwOUvAlzdEAWBT+X8pDlk/46Y=:9KQ5oELOYvo4e7C3soOjLuZgKv/emQNvRep0udxUH10=;
X-ME-Sender: <xms:64wcayDkSbKWNDSqut4hHhGJ4YDxpLTln6WOQ9-SLabAQLYYun2YXw>
    <xme:64wca5MtlWcbu6Q5K-j6NBLppkh6TzKpI8y23bpUb79nwI-Ac1vRtfbW1ItI-jcVF
    tXEO5oqUMLKP2BSPj9DUlfpS4jKSQXMHeqXBD4QvLo7tH70LMcMHwY>
X-ME-Received: <xmr:64wca5dc6Bi93Fo1xdmuZ4XgvE7UaFUipMwZYs74nWmKbBQpggEd9eEW-8Ow9g>
X-ME-Proxy-Cause: dmFkZTEuvs2j148iwqhgxE4Mdh4Qv03bwvc6n/ENq2UNEwkg9EnJSDXfWWfiwfUNYNIQLs
    gf0HzmRpG67CrvheY1+QHJXl5D7PSSRFZdh9u7aM074LKFrPQbnxYRkGmzgUoW9bHrSs12
    qCvmIk7N69a1QckO2QB3JxXna/Te/PwyzAdTH/EMrv2KffbwUGL6rWIyTwxsIbe1EVk2Cb
    PjggiEdISH0wWOhW+oljcIRIxWOUiCkGKMUh/xt39axNmEJzNEpIsKBvyRLzJ2D1kHL7q6
    05A0hHggmlAUWMx5nVNVEVQ/g96Fcp9K6EbmFG/wrH8IM8uloMQdk10vVO4+9m3UcZMyh1
    yUIx2UyczR0fbsfmKe6X1q3udGGIId2i+M8X9L/gVLgSfTDbISrkE1NBRS8tnc0X3W8728
    0rLRRJyYVI9xIb2Ozx9cpLW6inlade2BMwkjG3ewsM0zWm0/VawJzHtPbyDWOu7wT7E0pf
    jenkLgzuQIuahsAaAykJ40/092NlgHsh83jpmgleRm2+yu61r3+5ZLS8PNJMteA2amOG+B
    2R2eVjvIwAkEnmoQAhJTcgiIHoNfrEcN0kBOgWsQqYNjeNN+G70ZsHM05sORiTJpRzgX6d
    Y1yv8pCI2eQI0VPg5oOmMxOsDjCbyqVFhpUpYep6uw56ZdqzKDeDufzqdJ9w
X-ME-Proxy: <xmx:64wca64JGUlcah6QX2HD8wpbzFL19O-KkF-4gKR4dkvUvJi9yy1lNg>
    <xmx:64wca7LAOjZBVelWGzZCkOXpqZomqKWE19Zsyb8mUXUPNt3AWVwutA>
    <xmx:64wca0U_vBA5x-AMRfNvi5lXWPbtlDNMw_nOGIhwg7TxgoUiyg_3BA>
    <xmx:64wca3F2BYqM0XTvD5jX2Pjpxf3YPgKk5J-M6ECGSGB7wVAcZVcf6Q>
    <xmx:64wca1VulT9dpR6myBDm3oa4nvajWuxrFsDaO3h54y8Cau8q4XnZb5hO>
Feedback-ID: i03f14258:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Fri,
 11 Dec 2026 18:53:13 -0500 (EST)
Date: Fri, 11 Dec 2026 16:53:12 -0700
From: Alex Williamson <alex@shazbot.org>
To: Manish Honap <mhonap@nvidia.com>
Cc: Jonathan Cameron <jic23@kernel.org>, "jgg@ziepe.ca" <jgg@ziepe.ca>,
 Yishai Hadas <yishaih@nvidia.com>, "sumit.semwal@linaro.org"
 <sumit.semwal@linaro.org>, "kvm@vger.kernel.org" <kvm@vger.kernel.org>,
 "virtualization@lists.linux.dev" <virtualization@lists.linux.dev>,
 "linux-media@vger.kernel.org" <linux-media@vger.kernel.org>,
 "dri-devel@lists.freedesktop.org" <dri-devel@lists.freedesktop.org>,
 "linaro-mm-sig@lists.linaro.org" <linaro-mm-sig@lists.linaro.org>,
 "linux-cxl@vger.kernel.org" <linux-cxl@vger.kernel.org>, alex@shazbot.org
Subject: Re: [PATCH v2 5/9] vfio/pci: Pass the excluded range of
 vfio_pci_core_do_io_rw() as a range
Message-ID: <20261211165312.4db7b52b@shazbot.org>
In-Reply-To: <IA1PR12MB903059236E93BA971E5BE45FBD532@IA1PR12MB9030.namprd12.prod.outlook.com>
References: <20261206123843.1727988-1-mhonap@nvidia.com>
	<20261206123843.1727988-6-mhonap@nvidia.com>
	<20261208194117.421d5440@jic23-hlaptop>
	<IA1PR12MB903059236E93BA971E5BE45FBD532@IA1PR12MB9030.namprd12.prod.outlook.com>
X-Mailer: Claws Mail 4.4.0 (GTK 3.24.52; x86_64-pc-linux-gnu)
X-Mailing-List: virtualization@lists.linux.dev
List-Id: <virtualization.lists.linux.dev>
List-Post: <mailto:virtualization@lists.linux.dev>
List-Help: <mailto:virtualization+help@lists.linux.dev>
List-Subscribe: <mailto:virtualization+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:virtualization+unsubscribe@lists.linux.dev>
List-Owner: <mailto:virtualization+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit

On Fri, 11 Dec 2026 09:30:46 +0000
Manish Honap <mhonap@nvidia.com> wrote:
> > From: Jonathan Cameron <jic23@kernel.org>
> > > From: Manish Honap <mhonap@nvidia.com>
> > >
> > > A BAR of a CXL device can hold the HDM decoder registers as well as
> > > the MSI-X table, so vfio_pci_core_do_io_rw() will need more than one
> > > excluded range. Replace x_start and x_end with a struct range, or NULL
> > > for none.  
> > Unless I'm missing something, without also parsing some indication of there
> > being potentially more than one range this gets us no where.
> > 
> > I'd combine this with patch 7 that passes a list. Otherwise it creates churn for
> > very little advantage.  
> 
> I added this sequence of patch split as Alex suggested on v1:
> https://lore.kernel.org/all/20261202161929.77d44151@shazbot.org/
> 
> Each of 5 to 7 is a non-functional change, and the code
> after patch 8 is the same with either split.
> 
> Alex, do you want to keep these steps, or fold 5 into 7 as Jonathan
> suggests?

My suggestion was to try to break down the changes into more
review-able, incremental chunks, and I think we've done that here.  We
move from start+end, to range, to list of ranges.  This separates the
looping over ranges from the conversion to a range.  Yes, it gets
incorporated into the list at the end, but it's the simpler steps
that are the win, imo.  Thanks,

Alex
