Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796174443;
	b=DG3H/6wc4lGIMacQ49xpxdV0uMGS1tbEpiilSuoFhTSKniPKZdUge2eZXEtFgotJg4VC
	 Dzkg6y4gd3EDxEWz+VnuKHRItsXYwZfDRbJ1NfaWTpoEwRCEyG+IO13v3Ic0w8MiF4SMB
	 8GBy1GlK28LpteEb4wZyv8J8jRDu0kWfgtRXJ4Hgl6FzsIDcVJcj0dP1OO8GRVvK8ShaC
	 NMqX1RO3yZrM6+aqVMDLA89op/BzF/sizrGDeAkSxzNfcxY/sJCBKpFGBg+dSpa/l//tc
	 /939Lv2Tj4UV9K0wZhZjXleKI/N6wOOP5RI2at3l7SKChoL7s7Y7RQHhATSzE/K9chA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796174443;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=rtfk8MGJwDsCLLybDXnweTdQ25fZWqhMDVYmoBKGmVs=;
	b=YoIZyOc8GsODTpZlYlaq+Hf8wprvIm89J2oiTA5JUSLQW+Jp4ASyPRx3yMKdJr3ctnPH
	 D3EiMR0NYxVHxNF1Yp+F1zGUctofmhst/iYJxQit90TebJ3bniaxYXk0LbYlBDmevUIeP
	 eQPqIHaIsFXue5b+1lartiTUzsKAFojmyWOaRZ9pNn5OD+P94dAED8XSuHqxHPWQtPbTL
	 HcvgnZMTg94iHReJLDM/4wUbpEjtvj8PAMS3AiDF2jbxWG6JoEeJUZkUSIwe2nM8H9pcH
	 V3QXmNmP/L/CKGHBI9qY/hRBvquV2l5PRLToa3SlYzUembjwfF7OE5BKiTMuCEwVPDw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WxKYxqIR;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6F5E7606A31A
	for <virtualization@lists.linux.dev>; Wed,  2 Dec 2026 01:20:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WxKYxqIR
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D1B311F00893;
	Wed,  2 Dec 2026 01:20:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796174443;
	bh=rtfk8MGJwDsCLLybDXnweTdQ25fZWqhMDVYmoBKGmVs=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=WxKYxqIRmqvOPlJfLRShLhnrrIJiQSsPAy+wOJ6xl+wsgsVDIF1us6z7OaqMzrgpJ
	 XjUP5nFLxRiKQWocu2C2p/voPGFUQZH6XOhDzKRjvdtWleyNlRXlcvL7bs8uJ3Ea1P
	 1pIXtPM+9sobO9LZPnOgFBaBh2IUwXdDDrrZ1Y4XUitBY7Mv15MtPq5QwIJP7sckdL
	 dJcvg3BoLRmS1CcBU3LZpF3EIGza1EXVmGjM7PkK15iXlbXzDSxCBBCA3Kynz1FZru
	 jTmk3hRzy+asfVI5haelbzx4q5dS6AH2RQN0iQVrFrMtUqT8b778CsfUtc4M4KEP61
	 6OmvpXNUu3CNQ==
Message-ID: <sashiko-outbox-244601@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 1/2] vduse: reject imports backed by VDUSE domain
 files
Reply-To: sashiko-reviews@lists.linux.dev
To: "chenglong ma" <longpareto@gmail.com>
Cc: virtualization@lists.linux.dev, "Michael S. Tsirkin" <mst@redhat.com>, "Eugenio
 Perez" <eperezma@redhat.com>
In-Reply-To: <8c051ac47f91aa3c6583ab306b9b48f39c4a75d2.1796141756.git.longpareto@gmail.com>
References: <8c051ac47f91aa3c6583ab306b9b48f39c4a75d2.1796141756.git.longpareto@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Wed, 02 Dec 2026 01:20:42 +0000
X-Mailing-List: virtualization@lists.linux.dev
List-Id: <virtualization.lists.linux.dev>
List-Post: <mailto:virtualization@lists.linux.dev>
List-Help: <mailto:virtualization+help@lists.linux.dev>
List-Subscribe: <mailto:virtualization+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:virtualization+unsubscribe@lists.linux.dev>
List-Owner: <mailto:virtualization+owner@lists.linux.dev>
Precedence: list

Sashiko has reviewed this 2-patch series and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/8c051ac47f91aa3c658=
3ab306b9b48f39c4a75d2.1796141756.git.longpareto@gmail.com
