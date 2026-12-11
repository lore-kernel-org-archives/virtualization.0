Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797000386;
	b=QAykI2P5gvq8oMWRo89l+XTAoj1v1Ce7Ztp0UlkqD6rNbvQEyAkIdIuudDcM/cKAFOx6
	 k009SBFcUaE2xjffuNgLhMEm/4teH9Hf8PZMSoqkI8bNXIWKmxvt8/ZC4e5LbLJ03dumC
	 zt+3hmE9jp2qoCtgPrACZkYboRM7HYwzO+eCjdDmFI9jx/BPm7yalyZxQV+OGALVWwQpA
	 poqqutahocl0YD9zRLqPaMyqCISn24XrwCfRSq2tzSGGa6Uy2ZDU+qGjoT9lkKmbzhNA1
	 SXvlOjQwjEHvg9WeTQLzgavLIMqWP9rqU+Cue29os7AYuDFtNyDkQSEuIrwWX+4vyoA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797000386;
	h=DMARC-Filter:DKIM-Signature:X-MC-Rep:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:In-Reply-To:X-Scanned-By:
	 X-Mimecast-MFC-PROC-ID:X-Mimecast-Originator:Content-Type:
	 Content-Disposition;
	bh=DcAymV7LJSIIwIDjjnF5UnHT6jz8WgDUbVB6ZT2RCz4=;
	b=URgmOvF6LGp/FJ1a2ZytMj4e1wnZM3osb/pvbohDX/CqthZx0y8+N9iqc7a0WjOUpiYG
	 n3zPOzvoKiKyyQmhvqArXOqEMP6WCb2R2aitM2z7WEp2HnuXtN8JmINx0wErcpm50Xcf0
	 dkdpTU1fHAX7atvbLTntWB6XpR7RUQHd81r4PnkbzDp+QsLU9OWHh56lOMcZyhtjqyZ0B
	 pnU446wAsE+Ap6H9jDLU6xqGdIHvFPMPDFgzKmyz/knVkoK99X78a7b3gRzQUN25zrUqJ
	 aYub2oTjQ8EMu/L6stbToAo5QpNsV24YuDk33qSVt28WpOtGR6ABBY7TrXJ+7v3BUhA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=ghCaEpV0;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0ED51606A331
	for <virtualization@lists.linux.dev>; Fri, 11 Dec 2026 14:46:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0ED51606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=ghCaEpV0
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797000385;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=DcAymV7LJSIIwIDjjnF5UnHT6jz8WgDUbVB6ZT2RCz4=;
	b=ghCaEpV0EeQogRADMoaqo2IakfVwAr4k0XWFAMWIptIpbWZG3uIMiR1734CXbLMGxS5ghp
	TBee78PJf/J5LRm4Uq8MsQnvLlKgy2IOGlMcw8PoQULj53OUqyk/ll7nOIxhkm0lWPEfNd
	vsPqU2JXjLgtJOnPnM+/eysY8wONXiU=
X-MC-Rep: binary re single
Received: from mx-prod-mc-05.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-173-c7dy3hSIPm-oexJ8E1jK4g-1; Fri,
 11 Dec 2026 14:46:21 +0000
X-MC-Unique: c7dy3hSIPm-oexJ8E1jK4g-1
X-Mimecast-MFC-AGG-ID: c7dy3hSIPm-oexJ8E1jK4g_1797000380
Received: from mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.17])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-05.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id 2C488195E932;
	Fri, 11 Dec 2026 14:46:11 +0000 (UTC)
Received: from redhat.com (unknown [10.44.48.48])
	by mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id A90611956086;
	Fri, 11 Dec 2026 14:46:06 +0000 (UTC)
Date: Fri, 11 Dec 2026 15:46:04 +0100
From: Kevin Wolf <kwolf@redhat.com>
To: Christoph Hellwig <hch@infradead.org>
Cc: Alberto Faria <afaria@redhat.com>, linux-block@vger.kernel.org,
	Jason Wang <jasowangio@gmail.com>,
	Xuan Zhuo <xuanzhuo@linux.alibaba.com>,
	Jens Axboe <axboe@kernel.dk>, Paolo Bonzini <pbonzini@redhat.com>,
	Eugenio =?iso-8859-1?Q?P=E9rez?= <eperezma@redhat.com>,
	Stefan Hajnoczi <stefanha@redhat.com>,
	"Michael S. Tsirkin" <mst@redhat.com>,
	virtualization@lists.linux.dev
Subject: Re: [PATCH v4 1/2] virtio_blk: add fua write support
Message-ID: <axwMrN-zyFmT3WfU@redhat.com>
References: <20261211070740.318433-1-afaria@redhat.com>
 <20261211070740.318433-2-afaria@redhat.com>
 <axujrDXX0Srp7jPS@infradead.org>
 <axvSqxORcep7KnD5@redhat.com>
 <axv4JbaYqR7zVOT3@infradead.org>
X-Mailing-List: virtualization@lists.linux.dev
List-Id: <virtualization.lists.linux.dev>
List-Post: <mailto:virtualization@lists.linux.dev>
List-Help: <mailto:virtualization+help@lists.linux.dev>
List-Subscribe: <mailto:virtualization+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:virtualization+unsubscribe@lists.linux.dev>
List-Owner: <mailto:virtualization+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
In-Reply-To: <axv4JbaYqR7zVOT3@infradead.org>
X-Scanned-By: MIMEDefang 3.0 on 10.30.177.17
X-Mimecast-MFC-PROC-ID: Nd0rVcHVWTSi9xpNaJ3nU1-oPIYoLfKKiJhG4rzY8pA_1797000380
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

Am 11.12.2026 um 14:18 hat Christoph Hellwig geschrieben:
> On Fri, Dec 11, 2026 at 11:38:35AM +0100, Kevin Wolf wrote:
> > Am 11.12.2026 um 08:18 hat Christoph Hellwig geschrieben:
> > > On Fri, Dec 11, 2026 at 07:07:39AM +0000, Alberto Faria wrote:
> > > > +	if (virtblk_has_fua(vdev) && !(lim.features & BLK_FEAT_ZONED))
> > > > +		lim.features |= BLK_FEAT_FUA;
> > > 
> > > As mentioned last round:  please fix up the spec first to allow fua
> > > for zoned append.  We should not support something as broken as
> > > the current version of the spec.
> > 
> > Is that how you approach other hardware, too?
> 
> This is how I approach hardware standards yes.  And I mean that
> literally based on my work in storage standardization.

In the process of the standardisation, that's only fair. You could have
made that point when the spec change was under discussion. The RFC
patches before spec finalisation have been sitting on the mailing list
for long enough. That period is over and the spec change is done, so
you're a bit late now.

The spec can be extended with a new feature (at the cost of burning
another feature flag), that's no question, but that's a separate
extension then. Blocking FUA support for regular writes (which is
something real users are waiting for) on another feature that no real
world users have asked for so far sounds like a bad idea and will only
lead to a rushed standardisation.

Kevin

