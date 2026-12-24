Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798093112;
	b=RU0wGwm9f7tafYxl0eYWbxi6TeBxw9sDTmv4jHxlAGIAt+w6RyY/Moaqzw8YUPS9iyDI
	 aNyT5cje0iadxap6siWdbc9mVGgEKYqAFkBRgpz3Mznpd0bFzOuZfwrSGlNr8ENSDZjkB
	 TawjifGF2e0LWKItHASX1UsCuSX8gr25WBsMxHcTXsaEPKycFvRxjDYGOH4RtYWrBGUh4
	 H/zaVJXHMyH7suHim4v2abLUWPzZlpHQkOMMSCTyt3sv6USg9QmzDzg+mZHlyhdJJyoqj
	 JmswK+OjZyEi1Yli86MgFO9AYnaaDeKZ40u/PtwrzIY/7XurZXZULW23T1Mv+7wqSRw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798093112;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=y4c8RIoPfX0Qlwvc7Uc/FgbU7k5XrSIl9Qh++I8a0YY=;
	b=5U3hIYrcX/ccEm641U/9prAi8nip+pUqk0F6k46NXleyMMzHmQqxJmeRgzqM+yr3Rik2
	 eIFN4s6rn1JJUA25yt2jaq3XqBeU0UyadZxbu/vuX1OMQHh1Equ+I3XaWM/rR6RDE2AHo
	 pyD1Ui7i+347D7ZJAepzrQifz6OiokWkoTWarVHsUNFAdmFxbee0Srk4YejaVf3Y+lMQT
	 +cSpmtyQRK0SDadwExehSteqEFe/xtpvpH0tgGKNAoaBLSCR1hjT4bhZF+5XW4s0g6Y5p
	 y89pi7Q49TkaLqiUeQ+D5kYC2ozQZwYhQayQSAvnwT4Hio1kiWPAFkivc15cQly3svw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=h8PsNNd4;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 69536606A31A;
	Thu, 24 Dec 2026 06:18:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=h8PsNNd4
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9E5511F000D9;
	Thu, 24 Dec 2026 06:18:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798093112;
	bh=y4c8RIoPfX0Qlwvc7Uc/FgbU7k5XrSIl9Qh++I8a0YY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=h8PsNNd4L3gw/oHTgajMgF++YWM0eCv5pk6o5mp9pzupO7HgyPI57ClBffkKE3efd
	 pwd18KW50k3SVIESrU3BggZwv8AocK5ySsplvP7pl8B7r8iCgErV7SiOa6i+KjTjWF
	 ZH1PPsRX/ujWZXDmN4Ww3h4NQzlsRt2+Qjcg+5rUualv5b5gAalhu1+Ak+vlc9g/lU
	 qi6iGbdiqOlkykkgqyDrjsbbgD5qlcTdCt87HPkK88V2juqd3UxGbNfkiresBdAn9h
	 2nAFV3RyU7bppaqS9ePApLfApCBYg1sVEmLolBP+DnSqwNCGPeIxGFfuUAh6ujeTI3
	 mUKUowf1E5csw==
Message-ID: <sashiko-outbox-286927@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 20/25] drm/msm: Register DRM private data through
 devres
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jayant Shekhar" <jayant.shekhar@oss.qualcomm.com>
Cc: virtualization@lists.linux.dev, linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, media-ci@linuxtv.org, "Michael
 S. Tsirkin" <mst@redhat.com>, "Eugenio Perez" <eperezma@redhat.com>
In-Reply-To: <20261224-jshekhar-dcp-v4-v4-20-cc623f1deaa0@oss.qualcomm.com>
References: <20261224-jshekhar-dcp-v4-v4-0-cc623f1deaa0@oss.qualcomm.com>
 <20261224-jshekhar-dcp-v4-v4-20-cc623f1deaa0@oss.qualcomm.com>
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
Date: Thu, 24 Dec 2026 06:18:31 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] drm/msm: commit message claims bug fix for pure
  msm_drm_alloc_priv() refactor
--

commit 276413ab82a0e50da0933f4cacd3d5da80372fbf
Author: Jayant Shekhar <jayant.shekhar@oss.qualcomm.com>

drm/msm: Register DRM private data through devres

This commit factors the devres allocation and registration of struct
msm_drm_private out of msm_drv_probe() into a new msm_drm_alloc_priv()
helper.

> This ensures DRM private data survives component unbind/rebind cycles,
> fixing the case where msm_drm_get_priv returns NULL after component
> matching completes.

[Severity: Low]
Does this commit actually fix a NULL return from msm_drm_get_priv()?

msm_drv_probe() already allocates and registers priv with devres_alloc()
and devres_add() before component_master_add_with_match() since commit
d664dba6751f ("drm/msm: Keep DRM private data separate from GPU drvdata").
This patch only moves those calls into msm_drm_alloc_priv() without adding
any new callers, so there is no functional change.

Describing a pure refactoring as a bug fix can mislead reviewers and
automated stable-backport selection.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261224-jshekhar-d=
cp-v4-v4-0-cc623f1deaa0@oss.qualcomm.com?part=3D20
