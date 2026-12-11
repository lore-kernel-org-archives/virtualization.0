Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797029929;
	b=3BBbXDIhN+c6aU8wcSF5asPMOLvK0rboC3UXfyIeOK7wjHeTw9Ba16fwf1G9sUgnO27p
	 7vYYw/33DmGJIGuaxRutPesibyHsYDu/SLeRtn3hX4bCQYAtCwh3sMq+SdmFdwwCSoUOV
	 ArDYUKVSPax+m9xQjS6Ejy5LlQLwaYo26m00xiotp0XC1036PBOA1nR2E0CeelFDLhXwr
	 QYHmujIaoCLjvDGADRpHs6Jy4fnzO2eX58f/Z7w+UrEonD9WPAid0Dv5EBzk5l9hPD9Mg
	 P0t8rA2xwRN+LuSnFpmRz7GmNxrK79qzsER5NxD2T51YPmSFM1pbPiokCBPHf9IEcJA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797029929;
	h=Received:DKIM-Signature:Received:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To:
	 X-Cookie;
	bh=CqQh1OjXBawzkAws9r9QtsSNoU3Nn3iw1+pfyDuHPy4=;
	b=F1ByboQlxfFb2TMEZjgJP+1Bc2mC4d12UYQAaID4cXelFRlzCUXUD8SMSbbfmfP8E/G1
	 oF47tpJEXmoO6MOHHO38+m6Z+gBbeIu9BDK6qsAts4yOtdNuL/vk7ZYhVf1yNaNj7CXFS
	 bcQ/QBwC/ixUsjPM8u7z5mEGPEHpPVY+5OXeqE+nMBYMdjieaGAlAfjteMqJBqpHYBhZ5
	 Etl9IbCdmsUVEjW7Bb+q52jaAMikiEJ4tc/wqeyAbvcjMJUm3BN6KX1bzBiuep1/GhHBN
	 cRWmef+xc9pQ5mudrvMbzR1cFsdCY1idc5UvArw+2E42dYrQkgT65+leQ+Si4t0ureQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AdR1vihJ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AFA30606A31A;
	Fri, 11 Dec 2026 22:58:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AdR1vihJ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1AF541F01562;
	Fri, 11 Dec 2026 22:58:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797029929;
	bh=CqQh1OjXBawzkAws9r9QtsSNoU3Nn3iw1+pfyDuHPy4=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=AdR1vihJ94ULUPC0NHlfBc8scgJnYb0v36BvuacHxcFMMJQu2lmUfEyeYMeKy+x1J
	 0PCgqIptXQS1LbgPsyz8koyGJxNdwTvgbKk0JQ9c0daNsmmm5XF2vA8ickp+BpZ/gn
	 3+7R4JCfUqAvB4egNJ9Y5T4Z27ewqcJf+Ksdg1XyEnoA0JHAdaWYw/upLTYcw+owF7
	 1PeFCZ3C3NV3qYdH66Kbmm//m9KDdgx3ES2CetfRf11Tw5oSkhIzN0PMC+7PFvrSWf
	 RwSkE6guU+Fn9XR+duwACbWyHYnJOQyJHBDmmOYzkJ8DfQvYYE4APv3gECVX0ItK1z
	 tsPYw1yQWVB6Q==
Received: by traversing.sirena.org.uk (Postfix, from userid 1000)
	id D6D2236B9391; Fri, 11 Dec 2026 22:58:43 +0000 (GMT)
Date: Fri, 11 Dec 2026 22:58:43 +0000
From: Mark Brown <broonie@kernel.org>
To: Francesco Valla <francesco@valla.it>
Cc: virtualization@lists.linux.dev, linux-spi@vger.kernel.org,
	"Michael S. Tsirkin" <mst@redhat.com>
Subject: Re: [PATCH 0/9] spi: virtio: cleanup and small reworks
Message-ID: <db6545a3-7298-48c0-89c9-6a353b5cbdd5@sirena.org.uk>
References: <20261211-b4-spi-virtio-cleanup-v1-0-5b7c0a4d6e0e@valla.it>
X-Mailing-List: virtualization@lists.linux.dev
List-Id: <virtualization.lists.linux.dev>
List-Post: <mailto:virtualization@lists.linux.dev>
List-Help: <mailto:virtualization+help@lists.linux.dev>
List-Subscribe: <mailto:virtualization+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:virtualization+unsubscribe@lists.linux.dev>
List-Owner: <mailto:virtualization+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="zlFzKs/F2+sp4c3A"
Content-Disposition: inline
In-Reply-To: <20261211-b4-spi-virtio-cleanup-v1-0-5b7c0a4d6e0e@valla.it>
X-Cookie: A watched clock never boils.


--zlFzKs/F2+sp4c3A
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

On Fri, Dec 11, 2026 at 10:19:55PM +0100, Francesco Valla wrote:

> the series contains scattered cleanups and small reworks for the
> spi-virtio driver. Except for the error messages harmonization,
> there should be no visible functional change from the outside, as it
> focuses on removal of unnecessary or redundant parts, simple rework
> and reordering.

This doesn't apply against current code, please check and resend.

--zlFzKs/F2+sp4c3A
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQReagvpf3TrrA7BoYYv73Ows9A4iQUCaxyAIwAKCRAv73Ows9A4
ibpBAQD04wF/S/85PbI/t3RbYUo8BRG7kpBdDm/r0qigc0KTIQD/djJoupR63812
YBNR+HQZztnTcS6Y4XOtm5ysq8C8zQA=
=sUCQ
-----END PGP SIGNATURE-----

--zlFzKs/F2+sp4c3A--
