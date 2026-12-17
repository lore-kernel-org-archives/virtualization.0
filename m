Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797467184;
	b=yIhMZPBuVDOFLS/262smYbbBTw6dTUr1U1oR5ifJGhDWaVO2B2NyVdkvGH/pywIHL2U7
	 IDg5YMHQiUvKS5oopr2wt07jGfO1LLY5/cfgMyZBvTyVbHijq/7nTZat1Jy0xahD0gYb5
	 Da15ZBiKCfpSeHgu4p3R2QglJFekptsYy9AuEPBMWHjrVZQXraupK9xFVOR2HnQhwPT+X
	 V90T718RGCocChxyCcMV3jlAKnziivB5m9TSyYNdhEiUKQGwOM4PmlJaNz1Hv3BN8/+Ez
	 EISoNIA9xak733nb0XeEJFiMfPc5xMQI3/bPBEVAaLcYkpwsiCBWqyB1DHPSh7K0/rQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797467184;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=A9k618oIDkkg25TejcHNw4rrhy9Qypbk1E9PyAS+u4E=;
	b=nIOthjm+TAAb4WGWa+crxc6PNuhPI+D1fLLHsIwK1VMroVz8iNlK+cQ8lc9gnVaeNsEj
	 I5zZNjPMDRqViR2tAUngF2aBanyCb7GngAapbUtF2IyjrjA09aJDYowagE1EkuIlHR5a0
	 EtpcOoOD8R++L/LfR5uepIYqjKpEphuoUWbo2+gyxbauuBqH7rRa3CKECEsBtfi22cNoZ
	 H88hoG8PpUO5MDfCbvF10+vLAPEsF+LirmLXldgizk2J3Yp0DNTyChQ+QaUDseHcQIDUC
	 utWW0IVX0oci4HGcpdzlho1pwlv1qMKqND5csdzDZ/x85tPc+TYPu4Nlu3JgCih6SQQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=L6y2XYj5;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 459DC606A31D
	for <virtualization@lists.linux.dev>; Thu, 17 Dec 2026 00:26:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=L6y2XYj5
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F05C01F00936;
	Thu, 17 Dec 2026 00:26:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797467184;
	bh=A9k618oIDkkg25TejcHNw4rrhy9Qypbk1E9PyAS+u4E=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=L6y2XYj5U4ahCViMdNwI4nmfkyEnKYjwHYhoUzJgNrhzex4eXpdHrV8f8XqbZFUoF
	 2lwvoq7pKAuNYYB//90IueC+D8EJ4nBTJT2cVaO3DEZ1pJBa79fZPfBiYJyid9DZf5
	 ynYxaH8BGo9LFS9AEuZT9GheA9/izscY4rSFVGj8LLwzwA72QMGL9iszuV3C0Pl/6g
	 S+3l+hkJyyNcwdWxQCLKiAMUGRFC09CDuYDkd+8TzzxietTgeBeQNoHHVkBghRD2NH
	 EznZe+WBH5kJNov9aOeNWs5Tvo6Pr3dRJHxvsilEM6oPNbFyPiwgjaFGvOgjsKlxNL
	 dzESi9+1Kg0cg==
Message-ID: <sashiko-outbox-274248@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net v3 0/3] vsock: fix receive queue counts above
 INT_MAX
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ryosuke Iwahashi" <ryosuke@ikotaslabs.com>
Cc: virtualization@lists.linux.dev, "Michael S. Tsirkin" <mst@redhat.com>, "Eugenio
 Perez" <eperezma@redhat.com>
In-Reply-To: <20261217001330.2669971-1-ryosuke@ikotaslabs.com>
References: <20261217001330.2669971-1-ryosuke@ikotaslabs.com>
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
Date: Thu, 17 Dec 2026 00:26:23 +0000

Sashiko has reviewed this 3-patch series and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217001330.2669=
971-1-ryosuke@ikotaslabs.com
