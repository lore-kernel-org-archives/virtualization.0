Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798094291;
	b=ksVHAF3ZAvVXJGHpMoitQAxFmr6bbcMzSA94FhcpNehVHR1JP5s6Xk+jAX2lTAxN9vc4
	 oHxfX86+BUft3LEeog0bxCOKIOwSlnh0l/uCEDyHJAshXDjUi5mPXLHgtziIvqTcOzRMJ
	 K1MHlJX9MptIFjBJisel8yLNadmPXPlNkM+ECankYrUfb56/HhZ3bILNIKkcqF4i1MGtg
	 aqgDKEWrpRYDuP+Rs9Ckc6WH99E7ZdaN3bWaVHnZ5MIuqUzqu8uhc94dtCYdMV3aZcKnq
	 OBvE8K9BT5acqniDFb6HGYynRo3+nzC9Q7FWnCnDmf5QN4X9LSo6bc9s0ea7Vdmw3pg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798094291;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=HeBH7VDsGrl4N2FOzwtFuPRgKhCMeeSWuFWSiV5JV4I=;
	b=AJGECRV5f782a9SUJ5wtYA9eS9IXHyOm349qfYHTKrGfXURFWpJA5RTXUtkAduE5svlG
	 kibYguiKGhVIb8tiW2lqiaRL+A4ReuhjAMwsP52/Jv+mnVgo6YUvxVeKMXpC7lDkSZ2Cy
	 lQAoigi9Kk0Nry4or7OeZHSdF4JKlWKNKJkLiR72BHMFdv8mwZpwQKx94cO9Q0exTAx7P
	 sx7GdZw0/mXzfHmkUVarrXduLwQO8nPO7NIy62gGN283scbbCXrU6WBuq+t2Qh1mZoog9
	 6igYVPxki7uEqTNfgASwlOjt2hjDzGRwJ/KKaC75k/J9bx3OlHxQV/n9itQuWBs7Mew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MYKnb5j9;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 996D1606A339
	for <virtualization@lists.linux.dev>; Thu, 24 Dec 2026 06:38:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MYKnb5j9
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0AA181F000D9;
	Thu, 24 Dec 2026 06:38:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798094291;
	bh=HeBH7VDsGrl4N2FOzwtFuPRgKhCMeeSWuFWSiV5JV4I=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=MYKnb5j9WIPhJaxgWG/Lq7QYXy2ITmPcmIlrgmcPKbs7DhRiPhLbQH6vUHaRVqpm+
	 wR2lPDx/owX+8xz9+outEzWwID6rNP/SyYaeQoxzjyBjxCdMKPWiCBpExJEtKP/yfd
	 wa0ZBJKYuoAQsYeQ62jAVCW8UCdHmF0iz+rQjpG72xdV2MaMOf01q6v1evvmzSU4vO
	 fvWNt4kagw+c3UhywqbNlgr09yVbYijqetkSmQ1OBSr35oEmtAh3R+7LL79Sz9HTZj
	 fjxqM5zB2RsOJN8AUhvn3A+7JeVV6sZLNOb3RcudZXr/LLC8H9Bk83pfjJdkTsWAX2
	 NSDGr6pAiGq0w==
Message-ID: <sashiko-outbox-286945@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 00/25] drm/msm/dcp: Add Qualcomm DCP display support
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jayant Shekhar" <jayant.shekhar@oss.qualcomm.com>
Cc: virtualization@lists.linux.dev, "Michael S. Tsirkin" <mst@redhat.com>, "Eugenio
 Perez" <eperezma@redhat.com>
In-Reply-To: <20261224-jshekhar-dcp-v4-v4-0-cc623f1deaa0@oss.qualcomm.com>
References: <20261224-jshekhar-dcp-v4-v4-0-cc623f1deaa0@oss.qualcomm.com>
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
Date: Thu, 24 Dec 2026 06:38:10 +0000

Sashiko has finished reviewing this 25-patch series:

- Patches 19 and 23: no issues found.
- Patch 1 ("virtio: Add vendor-specific device ID"): 2 potential issues
  (2 Medium)
- Patch 2 ("dt-bindings: virtio: mmio: add optional power-domain..."): 4
  potential issues (3 Medium, 1 Low)
- Patch 3 ("dt-bindings: display: msm: Add Qualcomm DCP"): 16 potential
  issues (8 Medium, 8 Low)
- Patch 4 ("drm/msm/dcp: Add HFI packet helpers"): 12 potential issues
  (3 Medium, 9 Low)
- Patch 5 ("drm/msm/dcp: Add HFI device definitions"): 1 potential issue
  (1 Low)
- Patch 6 ("drm/msm/dcp: Add HFI display definitions"): 5 potential
  issues (5 Low)
- Patch 7 ("drm/msm/dcp: Add HFI panel definitions"): 2 potential issues
  (2 Low)
- Patch 8 ("drm/msm/dcp: Add HFI VirtIO transport"): 14 potential issues
  (1 High, 9 Medium, 4 Low)
- Patch 9 ("drm/msm/dcp: Handle asynchronous HFI responses"): 10
  potential issues (4 High, 3 Medium, 3 Low)
- Patch 10 ("drm/msm/dcp: Add generic HFI display commands"): 12
  potential issues (3 High, 6 Medium, 3 Low)
- Patch 11 ("drm/msm/dcp: Add HFI DSI and panel commands"): 11 potential
  issues (4 High, 4 Medium, 3 Low)
- Patch 12 ("drm/msm/dcp: Add DCP CRTCs"): 16 potential issues (2 High,
  8 Medium, 6 Low)
- Patch 13 ("drm/msm/dcp: Add DCP planes"): 23 potential issues (1
  Critical, 7 High, 12 Medium, 3 Low)
- Patch 14 ("drm/msm/dcp: Route HFI display events"): 10 potential
  issues (5 High, 3 Medium, 2 Low)
- Patch 15 ("drm/msm/dcp: Add DCP encoder"): 1 potential issue (1 Low)
- Patch 16 ("drm/msm/dcp: Add DCP DSI host and panel support"): 26
  potential issues (7 High, 15 Medium, 4 Low)
- Patch 17 ("drm/msm/dcp: Integrate the DSI bridge with KMS"): 10
  potential issues (1 High, 7 Medium, 2 Low)
- Patch 18 ("drm/msm/dcp: Register DCP display pipeline"): 14 potential
  issues (6 High, 7 Medium, 1 Low)
- Patch 20 ("drm/msm: Register DRM private data through devres"): 1
  potential issue (1 Low)
- Patch 21 ("drm/msm/dcp: Add DCP power provider"): 7 potential issues
  (6 Medium, 1 Low)
- Patch 22 ("drm/msm/dcp: Add DCP VirtIO driver"): 23 potential issues
  (11 High, 10 Medium, 2 Low)
- Patch 24 ("drm/msm: Register the DCP backend"): 23 potential issues (8
  High, 13 Medium, 2 Low)
- Patch 25 ("arm64: dts: qcom: hawi: Add DCP support"): 12 potential
  issues (4 High, 4 Medium, 4 Low)

Detailed reviews have been sent as separate replies to patches 1-18,
20-22, 24, and 25.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261224-jshekhar-d=
cp-v4-v4-0-cc623f1deaa0@oss.qualcomm.com
