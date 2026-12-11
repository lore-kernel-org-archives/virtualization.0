Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796958773;
	b=UgQ6vsDbon0TokLxLk+92P2VuDecHjBuMALFMv8cjnPNMDtJ23bPoCAfTwfz2x+QZEgP
	 4E7BrU0kzciAPX8lga2BCjh9wlAHG7Bh9CoNF/nRN4kN7yy/GlSWI7YvIvPWxBcsfBAWL
	 DWsN3W66ETLgN8HslLdcUZHfZzFzsywKqxUIWZ/hxmbj2BqJ0XMIdn/f7wQB6uBG2N3ju
	 li3AWFLvu87Ycf479SHbGRDfVd1Vf6n6hNeneqWwnqtc2bSfedfcBZyVVTiNx2TQRC9Gk
	 I8c5cbdnA4+z3/jhS/h/H/ewge1aWxDDn86cNQYVztehoh1LR3COOqeMeT/MdJ6aBpA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796958773;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=rg9EMx1Iz9ohPX05VlqlGDHbOms0Hd7BvAKMN08l/Mk=;
	b=mnIe05mcwJTSKmJX+vubr6NILmZk2+v3Pim+9NizwNgmXnqoBhLJwvHsCQ49jnWVCU/j
	 9/UR7qNK1N3u9UTy6lJwHE7EQcVJpC26WKqCXAPgOoimVkzw6KI52TwmCs7sst50+J6Hi
	 nU+z4k2qjqA1AYCyEV3Mwe+Lfyk3YcMHLmBeHEJ6D583MmDGT9Sn6JbEzDmgbbDtPO1xC
	 pMe5PEYznth+7Uv9OjcZjBD3qB4p5ipsumSdqPBrzt1I6tKP1BddQO88w4/YhCkLl9/Mg
	 lSZO7C3ZpQbdDvB9gmaf+IeYbuRVLXnjnDepZvPZ8R8Kh1kQ+PVGzQJLYN23tS8Ox+w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KXeTO4HV;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0DB27606A325
	for <virtualization@lists.linux.dev>; Fri, 11 Dec 2026 03:12:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KXeTO4HV
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6EE641F0092B;
	Fri, 11 Dec 2026 03:12:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796958772;
	bh=rg9EMx1Iz9ohPX05VlqlGDHbOms0Hd7BvAKMN08l/Mk=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=KXeTO4HVJABK77oz+KPtV19tnTM10N6Spd1q34AdwuDcDMH0t0JriVjKkr2/R46VK
	 wRQ/xVhSGpnv70y6+Qt8DpkeLfVidTWWMerZYq3/0X508zfbgmhO83ItmqbL4q8jC7
	 sTw2K8KAcHTeG9H0hpOY828VNfa9yuxc1TfyTEbre9wWsPg359ut4OOXMGJOw9aV/L
	 /SS2xf4hc+oUlComOoRJ9EG40fwT/2nfRK4pxkp3siUwIdyvNYtG3qiEhI9q82+1Rt
	 zrWfhP1FL8JYtrTZQLeL8xS90bPZ3bq487sXaXIQpE8f6aexlHCH/g4S9MDFmp8LiQ
	 gAbDvKi21Ew1A==
Message-ID: <sashiko-outbox-262432@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net-next v9 0/3] vsock/virtio: reduce RX per-packet
 socket overhead
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jia Jia" <physicalmtea@gmail.com>
Cc: virtualization@lists.linux.dev, "Michael S. Tsirkin" <mst@redhat.com>, "Eugenio
 Perez" <eperezma@redhat.com>
In-Reply-To: <20261211025655.17892-1-physicalmtea@gmail.com>
References: <20261211025655.17892-1-physicalmtea@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: virtualization@lists.linux.dev
List-Id: <virtualization.lists.linux.dev>
List-Post: <mailto:virtualization@lists.linux.dev>
List-Help: <mailto:virtualization+help@lists.linux.dev>
List-Subscribe: <mailto:virtualization+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:virtualization+unsubscribe@lists.linux.dev>
List-Owner: <mailto:virtualization+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Date: Fri, 11 Dec 2026 03:12:52 +0000

Sashiko has reviewed this 3-patch series and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211025655.1789=
2-1-physicalmtea@gmail.com
