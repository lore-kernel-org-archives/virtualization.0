Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796269836;
	b=M7L2rhuFVjXWs2fFH8wfO8kFsr5/HvF5dxDy30q094QpfT+ulkcsO2B6oc7MPaPzXHO3
	 oTa7CI/lZ0igx3yWI8KjKsCrGp+c+OW/kO4BSl6SkELW/Fz7EAExn7YdeERIwcnWGuMwz
	 P25Kvi/bTGX5/i47LZauWo3Et3zlHdoOsRIAsLHqw/1MY10v8C2Rnxc6YHt2Pe/kEHq0W
	 FeNC9v2Tx5s9IGLY5lj9GtwunuEDeb1dS8mACeTSSglrqo56JVdTTeFgvw1BebyB0yHQ3
	 QnQctpgTKQVt7g7d2Td6wIudGXnX3VhhAzSiDvqNFgou/c/KNg3Q7uzoE1Zl6vlBr0Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796269836;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=om1Ht/+dUt7RnS5pb66dmamRS6ww0GdSmaP35GTcOgc=;
	b=CEN65ylHZxHAVHba6hii1oB7zPb4uVm9G/7u3XsVMJXYRtRbiyGA5WFiz+Q4R5ypcPWx
	 e2HyThVjt3LP45yqSaljxMcTUzmHBOXC5gBhySShsafoQtaBizLijEol9pIRO+oCVctfL
	 7pG0Y08YWokwsD4qfpPMwadfuH9SgPUOqjN6P/tBSAKhojxgGBiEcgr1hfZyWT1Rqhtkz
	 PE4+WkSf2bcK5bTDWOgyLWZewSJCEaeGbNEp1ObLQUDCox8sapqqFEmYD3Z2CIrcj0gVW
	 uhmHQT29q5Osnu/1o/yyupa2EL0VCmAYGlG5+qZVrGiNy45Yd74loB3TbwRLUKyocpg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bLEkH2f1;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D2C30606A32F
	for <virtualization@lists.linux.dev>; Thu,  3 Dec 2026 03:50:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bLEkH2f1
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5D15B1F00893;
	Thu,  3 Dec 2026 03:50:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796269836;
	bh=om1Ht/+dUt7RnS5pb66dmamRS6ww0GdSmaP35GTcOgc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=bLEkH2f1A/N9C6MNm0AlQra8MbpQNiBwKDM2mr/X1Z6itA1Zm/AxxT6aTC/gGSqZG
	 uC6URJHfbybOhPP1NCUp5bxaZumbx1xh72QaDDtVuz4zj6LmGXVPrhNMpeennNWp1X
	 aBI0TBVgUcxW4lp7DsH1ClnrqrC7XFzTJWuMisWQ/UFWTOtIQmnJPBNdRQBJfHLxe9
	 MKi7rFlxbMcQGt6vb7ZoTCkqi4olKFcffe2KuoadcE18ftq/m+cl2Ho69AuduOLuqN
	 Kn+oZyNrfYFYTftUr2oERMGC1MMz4M9TKRXEEPf0fkGAkWELMh5NKFFnsw2HPE+Naf
	 rIZ90d4j8051g==
Message-ID: <sashiko-outbox-247123@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RFC net v9 0/6] more virtio-net csum hardening
Reply-To: sashiko-reviews@lists.linux.dev
To: "Showta Ishizaki" <zakinko@snowrabbit.org>
Cc: virtualization@lists.linux.dev, "Michael S. Tsirkin" <mst@redhat.com>, "Eugenio
 Perez" <eperezma@redhat.com>
In-Reply-To: <20261202.rfcv9.41657.0.zakinko@snowrabbit.org>
References: <20261202.rfcv9.41657.0.zakinko@snowrabbit.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Thu, 03 Dec 2026 03:50:36 +0000
X-Mailing-List: virtualization@lists.linux.dev
List-Id: <virtualization.lists.linux.dev>
List-Post: <mailto:virtualization@lists.linux.dev>
List-Help: <mailto:virtualization+help@lists.linux.dev>
List-Subscribe: <mailto:virtualization+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:virtualization+unsubscribe@lists.linux.dev>
List-Owner: <mailto:virtualization+owner@lists.linux.dev>
Precedence: list

Sashiko has finished reviewing this 6-patch series:

- Patches 1-3, 5, and 6: no issues found.
- Patch 4 ("net: resolve uncommon partial checksums at ingress"): 4
  potential issues (4 Medium)

A detailed review has been sent as a separate reply to patch 4.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261202.rfcv9.4165=
7.0.zakinko@snowrabbit.org
