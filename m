Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796317084;
	b=K8kYV18Sh7h34GZS6TmgsD5MFjSGry/IEAtuOCq8FqX0zh0U4HyQv639LWCNY9BHVJA2
	 IiXgy+bPUmQKmJVj6rAReLcNBY5BhNiF5nBbGpeWcJmQb0ZFs/YW/CF+0Se6ScCyirYJ6
	 jNvdGsilTJVRseUJrUs7301t+ZDz5irFOwF+j8plzOP5nifg8CNHDSu6SGQp/rpY8PBp3
	 vDT+6hiZ/QFkaPtielhe6lW4keZOwFYK2deQVyyGNfTa2mL5b8ZtaJLif46fONwTnRyzf
	 nLA9uvjheckA6X+5jkR2Vdkdd2Uw3i4eg2i5zRu7nAU9yZX4JR+BJOOPA4yNymR6c0g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796317084;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=8PhKvYml3wC3k7PJo55/vuhOPyODkYW+XYC7cZT+Mbw=;
	b=OLE6MR6Ax2e8u12G6s1WNWTjJ7y5qpLS6LqSpbG2Cf4Qj7TJBv/qQjg/KAoelTbUCw+l
	 wbLwY+VNe2ViA5T5PvIZdftoE3JPPKJ6Z6X9xOrTndkpJ3+6m44CeFTfHnoq5TxASIB8A
	 gwDtPftIo22uuw5zTcQxa4TTeZFU/46ohEZcYv1BmyCdNZ9rmfVlYyVfIr1lBO/QhLo2Z
	 BfboitgB1LBrbECZ3VGes4GGITtYXDk6z5S56rO7hf8qJL2xEXELU9JtQQ527H65XjoYH
	 M8y+6XuDkZDrHTfyF+CZv2hRdiy0OXt2GHg9cWEHvpgRv8/TnQ/pP1lRX8IZdqsPS/g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ISzVO1TL;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CA38B606A32C
	for <virtualization@lists.linux.dev>; Thu,  3 Dec 2026 16:58:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ISzVO1TL
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 33FEF1F000C1;
	Thu,  3 Dec 2026 16:58:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796317084;
	bh=8PhKvYml3wC3k7PJo55/vuhOPyODkYW+XYC7cZT+Mbw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ISzVO1TLWznYYhHENfX2Hl2BjSIXjlHL4UZysPnqqOLccm2+9E10jvZt1dnoEbDBF
	 8ZpD7zYJtzliUKFfz+t+q/W0/TZzskbr7Xsc5MHsOB6yDzuCYzwbuOLngCnLD1k0z2
	 Og//S32IacqqTjLd5W1lZqrBPsJ044SzvMZTi1EUsKHcYfwNcXqpBAaSk1Fg55rIKa
	 t88F1mbzNbdOYijKFbqyCTuQnyZmrP+zQXSbbbmT6VTxwL9wHTYzTip52+QhrQyTNH
	 9Stm9m1E+VVGDJvNwko5GQWMPPEnMWNEdHguKLRYZXqncVioqeTpqbZO7sMaqDNsbA
	 HkqHi73gOMoVw==
Message-ID: <sashiko-outbox-248230@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net-next RFC 0/5] vsock: constify transports
Reply-To: sashiko-reviews@lists.linux.dev
To: "Michal Luczaj" <mhal@rbox.co>
Cc: virtualization@lists.linux.dev, "Michael S. Tsirkin" <mst@redhat.com>, "Eugenio
 Perez" <eperezma@redhat.com>
In-Reply-To: <20261203-vsock-constify-transports-v1-0-ed0c08ca9e0c@rbox.co>
References: <20261203-vsock-constify-transports-v1-0-ed0c08ca9e0c@rbox.co>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Thu, 03 Dec 2026 16:58:03 +0000
X-Mailing-List: virtualization@lists.linux.dev
List-Id: <virtualization.lists.linux.dev>
List-Post: <mailto:virtualization@lists.linux.dev>
List-Help: <mailto:virtualization+help@lists.linux.dev>
List-Subscribe: <mailto:virtualization+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:virtualization+unsubscribe@lists.linux.dev>
List-Owner: <mailto:virtualization+owner@lists.linux.dev>
Precedence: list

Sashiko has reviewed this 5-patch series and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261203-vsock-cons=
tify-transports-v1-0-ed0c08ca9e0c@rbox.co
