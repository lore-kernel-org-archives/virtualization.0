Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796310361;
	b=hqtrMmIciWEF7M40/dbEf+0YaS0oGzU0zq0GmRLfa+sQEVuaHMMLxpL4d877njqSxDFB
	 Ai01bjdqQd26jUH6U77m3UHhRJUUs1VM2gkP35ZDARxRCXGsXPV3JESYFI82bFQjKTU1j
	 Q5Micuwx/4y3ueQuRll46GpMNuWYDMwTDe6SU8s7sKO+Vm9ipBhXCzPtTpEu1skVLX3D0
	 VBRKtrj4ytWykRN52g7I7H84pH40KA6KooJ7JLDtt/CyoJCce8BJ/KAoWPCJFjUFvMgUE
	 qRi2avvFLT2e8zvDvbcQUCFqkaeu/LNRNyCd1zLLhScm2dxAk/ZJcytzeLaeTvJpagQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796310361;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=vvGYcKdt3IXgV8Cn90zZjgAB3m9mFps8hiLWdDjOlas=;
	b=2vGtF2ZWRn3imjIuDpLWRlgkqw9PxLPfDL2I2c5iu+nJ06eijVcWeTFk6Em14kAfcUrH
	 PvEWH35GW0pc5uXIEO3IphcB4kJLMsfu0/atCHcxr4uXq3JtNWNho8EBa9ee5m91xl2l3
	 /4bq4F87xzsTTmhIOqUha7fkAjcT5dTj6hR5Z2FaZsNBrhw4sGeJ6YJzPujTZdVWwAHxw
	 7p65gs8jGbwd0C0RJUWCL8V61pIrDPTFVyIFc0Y4a7Cs3i/Im2FKLcsJZOS9n03cftGDN
	 2tkw8qk+Bfzs3VuBMdhw2CRPHTNzGeXZQetfBouF75lImCit9jIF5qbIMgX8Da0Z2EQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cihxXpF9;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E806E606A686
	for <virtualization@lists.linux.dev>; Thu,  3 Dec 2026 15:06:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cihxXpF9
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8B9511F000C1;
	Thu,  3 Dec 2026 15:06:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796310360;
	bh=vvGYcKdt3IXgV8Cn90zZjgAB3m9mFps8hiLWdDjOlas=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=cihxXpF91DYyfjcYaMBgW348/38WZ5BrK0br7TvjZ1kwCrKXwk/kZgxu7m7dZ+5lB
	 dxYxg/fHkt6iOfdpsZ6eNQEhOQ+ve7cM0epsKvLR492zxUPJmDzzEoZIXGd+INDHM8
	 EB6d9CG3GYbUKWY933t59xammkKft3NUox33Ux3tE4Xy0U3nsuM9HrT7BgbhMaRJS8
	 y326LCS86LiDWiP29VM+CNoKEjNgCLf+77Jfz73F54Ih2YiNyr1pd4VuVPtLbsga0z
	 Y152LeLk35fvgDXRuu/lt10JXVNdRY8UgUOrxr+xQQ3dNa4LFIuMevaOh1RQEyU8pR
	 zN7+AjTF4lFLA==
Message-ID: <sashiko-outbox-248067@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net-next v24 13/14] virtio_net: Add support for TCP and
 UDP ethtool rules
Reply-To: sashiko-reviews@lists.linux.dev
To: "Shahar Shitrit" <shshitrit@nvidia.com>
Cc: virtualization@lists.linux.dev, "Michael S. Tsirkin" <mst@redhat.com>, "Eugenio
 Perez" <eperezma@redhat.com>
In-Reply-To: <20261202150502.3350030-14-shshitrit@nvidia.com>
References: <20261202150502.3350030-1-shshitrit@nvidia.com>
 <20261202150502.3350030-14-shshitrit@nvidia.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Thu, 03 Dec 2026 15:06:00 +0000
X-Mailing-List: virtualization@lists.linux.dev
List-Id: <virtualization.lists.linux.dev>
List-Post: <mailto:virtualization@lists.linux.dev>
List-Help: <mailto:virtualization+help@lists.linux.dev>
List-Subscribe: <mailto:virtualization+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:virtualization+unsubscribe@lists.linux.dev>
List-Owner: <mailto:virtualization+owner@lists.linux.dev>
Precedence: list

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [High] virtio_net: malformed Signed-off-by trailer in commit message
--

commit b15c571b89a0dd07dd32bb70081ade133aa32c70
Author: Daniel Jurgens <danielj@nvidia.com>

> virtio_net: Add support for TCP and UDP ethtool rules
>
> Implement TCP and UDP V4/V6 ethtool flow types.
>
> Examples:
> $ ethtool -U ens9 flow-type udp4 dst-ip 192.168.5.2 dst-port\
> 4321 action 20
> Added rule with ID 4
>
> This example directs IPv4 UDP traffic with the specified address and
> port to queue 20.
>
> $ ethtool -U ens9 flow-type tcp6 src-ip 2001:db8::1 src-port 1234 dst-ip\
> 2001:db8::2 dst-port 4321 action 12
> Added rule with ID 5
>
> This example directs IPv6 TCP traffic with the specified address and
> port to queue 12.
>
> Signed-off-by: Daniel Jurgens <danielj@nvidia.com>
> Reviewed-by: Parav Pandit <parav@nvidia.com>
> Reviewed-by: Xuan Zhuo <xuanzhuo@linux.alibaba.com>
> Signed-off-by: Shahar Shitrit <shshitrit@nvidia.com>=3D

[Severity: High]
The second Signed-off-by trailer has a stray trailing '=3D' character after
the closing '>' of the email address.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261202150502.3350=
030-1-shshitrit@nvidia.com?part=3D13
