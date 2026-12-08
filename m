Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796757990;
	b=3QRSISu/LccltWITYytDe8Y74DbIZyGvvq6PUG4pkF49RmCTFRTgW82xA27KUBIU9uwv
	 TtsivxwqY0ItP37knD7xVWNsyhjn+0+kkysqZ8ux4uf3BheV4zw8BF/pypZWeNsAoUSUt
	 Y5XUjSqYhB5ybIpb/UpVkG8MTdyp0Zp0Zr7VA28ToDAu9ktLTPBvsT22Is4xeewm4BBo8
	 bZhmHgtL0mPByh34eskBFmEJ8FoS81dqkTSkwr/Wc6kyZHw6qjGCS25XorS/qPCxoopq2
	 Ii0hy/qg8oVpZZoLIztD2RKuff9Y8GhBSqnr/cT2pI0Glu/8ZYyQZeMvHoukeN/0iYg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796757990;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=hWkdumRJt7GvN/47RYifzo200f2f+qR/E4HMXri7e2A=;
	b=H4E43foPj/7R+0YOk/jeg/Uz4CR9cjYdmaQg2B/nd1q2iCmQS0ieArjwXVUvf2I35zoA
	 aB80/MUIkYJ3azDsEGFMqntPTYk4hxp+HX2UfBk0udydRHrdkQnEdNvVNfGpcmRVXR882
	 PgpuRSqhNv8FVNefDUl+Ls43kqoaqDIkxK/CI/zZ2VXfemAkdKwzwlGAI+qW4vdXRduWT
	 JW8wmaH/oIl0cxk08SxwKDIZWHYATeaWJjE7l3heUJg+tZ+KbPXInARX/mrDcQMU/w3xk
	 oAmVFmggWjlfd6VGAyKO7GBVD3+M3+CggOEdmfTC2diUzxl2bBX6lZLp5VBIPSYt8cw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=O9Z4JC6g;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 66666606A31D;
	Tue,  8 Dec 2026 19:26:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=O9Z4JC6g
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B7D2B1F0092B;
	Tue,  8 Dec 2026 19:26:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796757989;
	bh=hWkdumRJt7GvN/47RYifzo200f2f+qR/E4HMXri7e2A=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=O9Z4JC6gBNL3328j1XSoNauyMdJsoNwsqWRhx99gcGqcwvNJedetUEMCwZt5Dp7ZG
	 knTSNPf/mKJR2uvRmBUlFR7D5ioxVgqYddW5kCxj4Nspt4wEhvtCFE+d5kuUfNzKbE
	 /nldxjabOS93SDTTnkrV7pVuHcdq61+VDA62jMa7w3FXtVIuz7bOsRM9STvunQF3xk
	 hhGhXCHUalrmtGSd9HOFF9t95dNMwmUDsKp0gH9ZSwWO/IftBQWIs8yd5CeG2ZgFO0
	 BK/CGC2ARGr+4QCI41KTu5lISBkyWs6WGTR7my5Bg9AyeZhxO8RMQScO4YwybQVIFh
	 ngP1hVP2WaK3A==
Date: Tue, 8 Dec 2026 19:26:28 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: Yishai Hadas <yishaih@nvidia.com>
Cc: <mhonap@nvidia.com>, <jgg@ziepe.ca>, <sumit.semwal@linaro.org>, "Alex
 Williamson" <alex@shazbot.org>, <kvm@vger.kernel.org>,
 <virtualization@lists.linux.dev>, <linux-media@vger.kernel.org>,
 <dri-devel@lists.freedesktop.org>, <linaro-mm-sig@lists.linaro.org>,
 <linux-cxl@vger.kernel.org>
Subject: Re: [PATCH v2 1/9] vfio/virtio: Release vfio-pci-core state when
 legacy I/O setup fails
Message-ID: <20261208192628.3057e8d0@jic23-hlaptop>
In-Reply-To: <6955ea0e-fe3a-4618-bc1c-679f7bac03a0@nvidia.com>
References: <20261206123843.1727988-1-mhonap@nvidia.com>
	<20261206123843.1727988-2-mhonap@nvidia.com>
	<6955ea0e-fe3a-4618-bc1c-679f7bac03a0@nvidia.com>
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

On Tue, 8 Dec 2026 10:15:36 +0200
Yishai Hadas <yishaih@nvidia.com> wrote:

> On 06/12/2026 14:38, mhonap@nvidia.com wrote:
> > From: Manish Honap <mhonap@nvidia.com>
> > 
> > virtiovf_pci_init_device() returns the error of
> > virtiovf_init_legacy_io() without undoing vfio_pci_core_init_dev(), and
> > vfio_init_device() does not call .release when .init fails, so the
> > mutexes vfio_pci_core_init_dev() initialized are never destroyed.
> >   
> 
> Skipping mutex_destroy() here has no real effect, as the device is freed 
> right after .init fails. vfio_pci_core_init_dev() itself doesn't destroy 
> its mutexes on error either. So this is more of a cleanup, and we can 
> consider dropping the Fixes tag.
> 
> Reviewed-by: Yishai Hadas <yishaih@nvidia.com>
Agree that Fixes tag not really appropriate for mutex_destroy() but
good to call this anyway as maybe it'll do more than destroy the mutex in
the future. If nothing else, saves us checking if there is anything else to
clean up.

Reviewed-by: Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>
> 
> > Call vfio_pci_core_release_dev() on that error.
> > 
> > Fixes: eb61eca0e8c3 ("vfio/virtio: Introduce a vfio driver over virtio devices")
> > Signed-off-by: Manish Honap <mhonap@nvidia.com>
> > ---
> >   drivers/vfio/pci/virtio/main.c | 5 ++++-
> >   1 file changed, 4 insertions(+), 1 deletion(-)
> > 
> > diff --git a/drivers/vfio/pci/virtio/main.c b/drivers/vfio/pci/virtio/main.c
> > index 123ff5193812..f1ca774889f8 100644
> > --- a/drivers/vfio/pci/virtio/main.c
> > +++ b/drivers/vfio/pci/virtio/main.c
> > @@ -69,7 +69,10 @@ static int virtiovf_pci_init_device(struct vfio_device *core_vdev)
> >   	 * The vfio_device_ops.init() callback is set to virtiovf_pci_init_device()
> >   	 * only when legacy I/O is supported. Now, let's initialize it.
> >   	 */
> > -	return virtiovf_init_legacy_io(virtvdev);
> > +	ret = virtiovf_init_legacy_io(virtvdev);
> > +	if (ret)
> > +		vfio_pci_core_release_dev(core_vdev);

I'd put a blank line here just to make it a tiny bit easier to read.

> > +	return ret;
> >   }
> >   #endif
> >    
> 

