Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796985528;
	b=VYTDLa61pzc7P6MXquhmCbbqEPbOVi3hhS2tt46gEUZkpNWHgaySaPuo/4zS1ADMRLO3
	 gNBF37twtRYesJP0EAqYV34E6aNirKj4XHvl/o1cFiiyuBlGVUv1SSBYAarU/1Jwm7Czt
	 Meht362YSHoJ31eklCj3hzP+3X6al0oKtipehWfYBXhabJ2ydA0qe7eEcW6Wx8Myr+Qoy
	 TIOREmcOGIqvlwga3a1XhpgJeC+gfsdKXI0Bg9qvOymtmoEfbFL/bCthZf2OYM6+yF35M
	 oW/i63e1puonBRaMdE3aTh1TTn8U/BL1y1F4HRux1mnWqfI5Dz3AJKhzgBqnh7O6XQg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796985528;
	h=DMARC-Filter:DKIM-Signature:X-MC-Rep:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:In-Reply-To:X-Scanned-By:
	 X-Mimecast-MFC-PROC-ID:X-Mimecast-Originator:Content-Type:
	 Content-Disposition;
	bh=WNTaY/hmiR30aGa11rMaWYvc/Ed11coPyng//pOiCjY=;
	b=P6ZqKyeNW3dkmGejOpvs9cf5QVzH7Ir4E3g37l3UhBx2pSfBstHiYvdBdDj5P2745+T/
	 zM+DkY/GKKqy02S4UnkJJeLoumYJfC7zw461sLTOhAwweP672hdQ/7ygFcafnP4siGx5L
	 +crbQlSW1Sdt8iuPl7edq2x1qfcGGJU19lafS1PtIihRUcuQT597XjA5DZ8iMgKy3ALrF
	 SeSD8QDx4MeSnH8GlRvrbexANSHwJGY94vBg7/S6nhTRmSkkib37WIu5fIzu6yJ5a6VDG
	 Ql8l0zFuudRd3VkaLRyDxRiPupGqSt5lx6If4s8I1vg55GfBf7EB13QKP08L4/9qibA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=JkOdlowP;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 07462606A31A
	for <virtualization@lists.linux.dev>; Fri, 11 Dec 2026 10:38:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 07462606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=JkOdlowP
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796985527;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=WNTaY/hmiR30aGa11rMaWYvc/Ed11coPyng//pOiCjY=;
	b=JkOdlowP1GBp4jPxIrDT8/IkaMSVtDdWbGq8vXZdaK57870gNl0V+yXGnLAx1IrWteMyu+
	ZS8acmyykzittWYKw+QwL1pT0SxvkIbItZnmMs53D6NM5Hn89/4XdOOt+LlsIm/jLX+V8p
	XG0yDc2aeYtRXMqqyKUSIz32Ua1jR+c=
X-MC-Rep: binary re single
Received: from mx-prod-mc-03.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-53-QeZde_58M6qgBvVvMoNcJQ-1; Fri,
 11 Dec 2026 10:38:43 +0000
X-MC-Unique: QeZde_58M6qgBvVvMoNcJQ-1
X-Mimecast-MFC-AGG-ID: QeZde_58M6qgBvVvMoNcJQ_1796985521
Received: from mx-prod-int-08.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-08.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.111])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-03.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id 9E5311956040;
	Fri, 11 Dec 2026 10:38:41 +0000 (UTC)
Received: from redhat.com (unknown [10.44.48.48])
	by mx-prod-int-08.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id 12BC11800257;
	Fri, 11 Dec 2026 10:38:37 +0000 (UTC)
Date: Fri, 11 Dec 2026 11:38:35 +0100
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
Message-ID: <axvSqxORcep7KnD5@redhat.com>
References: <20261211070740.318433-1-afaria@redhat.com>
 <20261211070740.318433-2-afaria@redhat.com>
 <axujrDXX0Srp7jPS@infradead.org>
X-Mailing-List: virtualization@lists.linux.dev
List-Id: <virtualization.lists.linux.dev>
List-Post: <mailto:virtualization@lists.linux.dev>
List-Help: <mailto:virtualization+help@lists.linux.dev>
List-Subscribe: <mailto:virtualization+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:virtualization+unsubscribe@lists.linux.dev>
List-Owner: <mailto:virtualization+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
In-Reply-To: <axujrDXX0Srp7jPS@infradead.org>
X-Scanned-By: MIMEDefang 3.4.1 on 10.30.177.111
X-Mimecast-MFC-PROC-ID: iP4LLEZEo6bO5_jOQZBX4G3sXGqXHC9yH3LJnb7I_24_1796985521
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

Am 11.12.2026 um 08:18 hat Christoph Hellwig geschrieben:
> On Fri, Dec 11, 2026 at 07:07:39AM +0000, Alberto Faria wrote:
> > +	if (virtblk_has_fua(vdev) && !(lim.features & BLK_FEAT_ZONED))
> > +		lim.features |= BLK_FEAT_FUA;
> 
> As mentioned last round:  please fix up the spec first to allow fua
> for zoned append.  We should not support something as broken as
> the current version of the spec.

Is that how you approach other hardware, too? First the vendor has to
release new hardware that implements all the features you think would be
nice before you support it in a driver?

I don't think this is reasonable at all. When someone has a practical
use for FUA in zoned append (which apparently hasn't happened so far),
that's when they can work on a new revision of the device that includes
it.

Sure, the spec could have been extended for both at the same time while
it got changed anyway, and maybe it should have, but it's too late for
that. But now another spec change for something that has no users is
quite pointless, especially considering that it would have to be a
separate feature flag now and you'd still have to deal with the case
that the device supports FUA only for regular writes.

Kevin

