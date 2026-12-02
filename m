Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.145
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796253585;
	b=wS2cWujmXvRPEiohjB0hXXHEWPw65ZKYHrhoyz1dT5Zogxg45L8qsIAhLiQu6972MAGB
	 jQjmNp7HOn5hKw+JU55JmpRgS9FFufvsgZ6w9zDCCv2AgpamjuuehJt5ATq8uTOUfZWwt
	 EfYVmpcM670NaqqDrO1ivng+TuXLMVyiaku+12HGa7y16TdgiUgeF+UcqWRotWjZ1yuZP
	 +lAvkeJV4Ze4x95zShTThz/iVhoDKUMrDZUoXc6WKzlZ9TMe16xNXKBk6x+Eul5kgkLKd
	 bBd7Vac9B3WpEXYFljG8xt2d7QgQIgWfK0lKJOfcUaVN8FD3P1nBrGM/eXkGAMiZIAQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796253585;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:Date:From:To:Cc:Subject:Message-ID:In-Reply-To:References:
	 X-Mailer:MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=XfY4kn1xmfetuzuufY5c5a/fCw/YPaIPhR4COKj3UFw=;
	b=rQNDgqXrGl8Ow7P2UeBc9UY0XHKOCD7D8iRAakTs11zy2AAvo9yy7BGbUvBKIksIFZPO
	 nP4g8a5ToKBwSfY4Xp18UFoNSsB2iiVp7Kc4YNN50mJoHwcbD4uFK2whk1xZfcKPED8T2
	 5IQa85H9Wf+cj4yeCMM9E4cqvosHP3cVV5tigoOIzbPbbrMCajfVDliOm5dPwoCW96Hwf
	 7mNMxXUxyjacux+sawZBnLbuhOOjAlM1AWtJDjrTDNCQ4it1r1DpZWWkFOCb/kJcGe4hS
	 VEq3YLDP1EkOBCP+DqifGwn7xTXaMendii5MsqvflRR3GZsWEfzvU/j/4qTFMAzuNxQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=shazbot.org;
	spf=pass smtp.mailfrom=shazbot.org;
	dkim=pass header.d=shazbot.org header.i=@shazbot.org header.a=rsa-sha256 header.s=fm3 header.b=dqf7jIga;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=YwHdVolc;
	arc=none smtp.remote-ip=103.168.172.145
Received: from fout-a2-smtp.messagingengine.com (fout-a2-smtp.messagingengine.com [103.168.172.145])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 33460606A335
	for <virtualization@lists.linux.dev>; Wed,  2 Dec 2026 23:19:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 33460606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=shazbot.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=shazbot.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=shazbot.org header.i=@shazbot.org header.a=rsa-sha256 header.s=fm3 header.b=dqf7jIga;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=YwHdVolc
Received: from phl-compute-10.internal (phl-compute-10.internal [10.202.2.50])
	by mailfout.phl.internal (Postfix) with ESMTP id 56C2BEC0364
	for <virtualization@lists.linux.dev>; Wed,  2 Dec 2026 18:19:43 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
  by phl-compute-10.internal (MEProxy); Wed, 02 Dec 2026 18:19:43 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=shazbot.org; h=
	cc:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm3; t=1796253583;
	 x=1796339983; bh=XfY4kn1xmfetuzuufY5c5a/fCw/YPaIPhR4COKj3UFw=; b=
	dqf7jIgatvboQAm3FnPl9lgm1PeACGXrtEv48YIvU527xD5mXeRQyjj8jU0SQgN6
	9UlcCJ2F28Y1J3XEw/ZJngHdZKxxkd12VQdj4by32jdN2DGKWBdBz2Nc0kfbwkJn
	1K5aUMh7ulXVK7CFRyt+BjXSP6RyE2HGaNjkGqV4EF678PxptF8Xr0+wQ+HRqkwj
	LYMoRnQQ8CYEL5xoP6JCJuQSoQ+8re4X8WE7o2uc0KqS4QuJqzDb67oNMN2sHDX6
	WrBqghE/OtaeefdArLvuK9tHE/5H1gPrEnAnvVj4PhR6PMgpV/r3zulT/3pk4sMN
	/tV40e6Gm/oOQhhfmhJ/KQ==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm3; t=1796253583; x=
	1796339983; bh=XfY4kn1xmfetuzuufY5c5a/fCw/YPaIPhR4COKj3UFw=; b=Y
	wHdVolcFnx0CCgjJ2eBTKLRyYIefDbJuFOBz/7OZJrATPd+kDLytypZmiIjmFQE7
	lfwCVDJR77KWnbLW/KBXIaQKJVaK3OGrxxWAPgrwEc5alrC8u3qd89CHo6mn3wBO
	Q0RHKmZQJoJYjOTSKJGQ8iSrpBf5FtHyikMqkpoMHq1Um5M1NHvqKYvHl7CUlgDS
	1sM5NotzaeMc4Z2KHt4DFWWJp7M9+nA6SLxF8IV8Pk/6mL4mXS7Umw29yajrNHo4
	AT806QdcbLiwxe3gk7PADvboEuVky+SOjPfr6nwgXb4VJj7USrrth2lPJHreIRYL
	19qzNvHQRu73/wvVqi/nw==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=shazbot.org a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796253583; d=shazbot.org;
	mf=PGFsZXhAc2hhemJvdC5vcmc+;
	rt=PHZpcnR1YWxpemF0aW9uQGxpc3RzLmxpbnV4LmRldj4=;
	s=fm3:rsa-sha256:fUZwM3TrDd9iC/S3GT/TNRfqUUw7+td2S01H1s+6d4pvdOa
	JDBKGULOa9ZC+vwVJYax0msxgdpyACEGRgHLIaQbS1IYCvWYjPKyD13BBx8zleaY
	wJUmjVwzJX/IkaRtEf0P8bIIzxF5/A2+P3UvODAgCUG5seTY8kkDWeaWS9aQiqEU
	3MhGUzuc1+LJlRxkj4MPS4oAOOFf+NUnsTdLm6pVdPdh7txsOwvBtZCmktY29Xn4
	knTUNHkYQdSNf1HrjxboLB2IFrLfvPOsgpcJOGpKKlFYa32ZNnXRmAwuGStNVJK/
	Q9g1H4TF56Qz7eu8D9B0XGCajPEaWRAJXJVl93Q==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:Sr1iZee7gQeBg2dchVmgm616eYuMpwaRZ1DoV0z/cxg=:u5LJ590FX0mzaluALq/DZ0iUgtqeqGkIu2tXEGqPnxY=;
X-ME-Sender: <xms:jqcQa_PacdgFUdFFy4hmOOJejuCP1MdjUZHM-NWE8PJUt_A2GSK-pg>
    <xme:jqcQayFdMzDLev1uO-OWAmft5pGH043P6TzlIMu8KS2AKEjLNfy0LXkTRe6iYzOqs
    vxxce3J5RAYoxw9HIVcrfF4p3SXA80nVvKE8bqA8k9iw62Vg-PC7Vc>
X-ME-Received: <xmr:jqcQa9xaj-17fIk7J1at-FlSvt5S8Iq1ztlJhmlKVoEa-8BYagB9IHYa7z4c9A>
X-ME-Proxy-Cause: dmFkZTEXyJb/eDIsSuK7ylBpLNPCpyBiPHtP5oCEDymQX6axQbKaf//wvBpF5DodnHZQmQ
    CPcje2n4s4+jBJlsN5S4zJn5/+3MY94vy8XAJ5zfIVL9vALh9DKVxdzS4+p+FXyDMg3Qq5
    gCv7O1RNVQoPOK2cUfwQx8KrqlLE4ZKVuVahi8OTwdk1v0o4xuAJX32kPNM9Xxlm4sugYa
    hQIMy30wwn1jJAIi93mvI3Mj2yo8Ks3GSQbaVyIrn2V/fXGk345CghTD8xQ3I8y68y1+bp
    bwCW9rFjOYYdIvmp2b3gUCcXkFG16jep2G4r/+dNf77mkLDHUv/rGMo3vDMdWkfP5DoAH8
    LUDG/llOTJnQwQ8cjIEcZ9tehzj58nQm3112NGmyjTc7Hfo4rZILpPuUo6ZDnG0yny3WXF
    cQjCr4a2O5LrT4oTQvXPvqN+i7nHobg0Uall+zOfHXmVtf9ZQb3zLsqk+kD79HUfEW1cC3
    gm6+kEdzkbnFuZ66rs4/1iz4zUzUkR+JNRaikRq+sQwPIRbYl7YH3ssqFQ/x1Mkn4hkgp8
    /qr/C+TYLHL6wg1yBtn7HXtYdjzlV/dPCX/B8yj0YtjFdzpSTfTapf2PHBIiHTSLDEvlyf
    3w95y6bcvpYyi2WITSQcJ4FB40Azpvmcs1mvDsrOwhW1b8OztlAUJ+ZKp5LA
X-ME-Proxy: <xmx:jqcQazrW5c54ih2Q89qhTH4GLCLJuNpi2GMmqrDv7SmQeuOzJMqEgw>
    <xmx:jqcQazl0vNzeUk-AdYkBgkl4dgrEQeutPqKpm7ebu5CMKm9NVqiKJw>
    <xmx:jqcQa9VRokQDI-RTEca_wFob0xZpq9e0OxZDIgdnT4_mNBNtk4rvSQ>
    <xmx:jqcQa3pA6M1sFBQEc9Bf7ACxMF6_s7og0urSd--3mHt5psmjgaEUJg>
    <xmx:j6cQa75tQ4SAbeKSeuJ7UDo1Kz2957drrSEt2R046EuzGTO2SC47lXgS>
Feedback-ID: i03f14258:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Wed,
 2 Dec 2026 18:19:41 -0500 (EST)
Date: Wed, 2 Dec 2026 16:19:23 -0700
From: Alex Williamson <alex@shazbot.org>
To: <mhonap@nvidia.com>
Cc: <jgg@ziepe.ca>, <yishaih@nvidia.com>, <sumit.semwal@linaro.org>,
 <kvm@vger.kernel.org>, <virtualization@lists.linux.dev>,
 <linux-media@vger.kernel.org>, <dri-devel@lists.freedesktop.org>,
 <linaro-mm-sig@lists.linaro.org>, <linux-cxl@vger.kernel.org>,
 alex@shazbot.org
Subject: Re: [PATCH 2/5] vfio/virtio: Release vfio-pci-core state when
 legacy I/O setup fails
Message-ID: <20261202161923.71db314d@shazbot.org>
In-Reply-To: <20261202093250.1683744-3-mhonap@nvidia.com>
References: <20261202093250.1683744-1-mhonap@nvidia.com>
	<20261202093250.1683744-3-mhonap@nvidia.com>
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

On Wed, 2 Dec 2026 15:02:47 +0530
<mhonap@nvidia.com> wrote:

> From: Manish Honap <mhonap@nvidia.com>
> 
> virtiovf_pci_init_device() returns the error of virtiovf_init_legacy_io()
> without undoing vfio_pci_core_init_dev(). vfio_init_device() does not
> call .release when .init fails, so the state vfio_pci_core_init_dev()
> set up is not released.
> 
> Today that state needs no freeing. vfio_pci_core_init_dev() is about to
> allocate an excluded-range entry for the MSI-X table, which would leak on
> this path. Call vfio_pci_core_release_dev() when
> virtiovf_init_legacy_io() fails.
> 
> Signed-off-by: Manish Honap <mhonap@nvidia.com>
> ---
>  drivers/vfio/pci/virtio/main.c | 5 ++++-
>  1 file changed, 4 insertions(+), 1 deletion(-)
> 
> diff --git a/drivers/vfio/pci/virtio/main.c b/drivers/vfio/pci/virtio/main.c
> index 123ff5193812..f1ca774889f8 100644
> --- a/drivers/vfio/pci/virtio/main.c
> +++ b/drivers/vfio/pci/virtio/main.c
> @@ -69,7 +69,10 @@ static int virtiovf_pci_init_device(struct vfio_device *core_vdev)
>  	 * The vfio_device_ops.init() callback is set to virtiovf_pci_init_device()
>  	 * only when legacy I/O is supported. Now, let's initialize it.
>  	 */
> -	return virtiovf_init_legacy_io(virtvdev);
> +	ret = virtiovf_init_legacy_io(virtvdev);
> +	if (ret)
> +		vfio_pci_core_release_dev(core_vdev);
> +	return ret;
>  }
>  #endif
>  

This should be framed as a fix, even without the coming list
allocation, the mutex init vs destroy is unbalanced.  The QAT driver is
the only other variant driver with failures after
vfio_pci_core_init_dev() and it correctly calls release.  The bug seems
to date back to eb61eca0e8c3.

Also note that in patch 3, you're introducing a call that can fail at
the end of vfio_pci_core_init_dev() that also doesn't unwind.  That
needs to be fixed inside vfio_pci_core_init_dev().  Thanks,

Alex
