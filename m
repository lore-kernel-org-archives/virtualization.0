Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798613231;
	b=RudI/Wqr5uF8+1P9UB69IBe8Y8zRAA/PIUJSdcDBNCTKaN9o6k0H5oBd1V2un4HqlWNB
	 VuMMZNSnquWLT7juDbRwObOueB3BvVMGafgIOyDVjghSyFwOKBzSetTanNh0tfd1oSxN7
	 OS7HskdP1fhKZ6bGQQbx6g607cZmdyWIvkj90xJZgH4P0t8XKxo0hwb3iCtQOrji9lzu+
	 D3W++HWa/iyPkbSs9XW3i+4E3okpKDKQr/a9/yLGgMhXuOJwCWQHgyBB+aqDWo2XG3chi
	 q+n20YPghXzLr71V21yblsMImEtOwbhX4iEuhbvDDknt7oN9xA+C+xaCsv0Oi1UzuZA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798613231;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=4SS8URtfMDpcOBjNMoNxvxfIPkMyslGuuEbEZKAdsmk=;
	b=5B5/DVksSNCcYG+kqxOCwN8HmDdhI3pdN46zTgy4sjvL0RlmgXrDPaQoR09fdTyiyK7l
	 xx67AEoEn4vA2RI1gnDerfIsIyDKat6a0lAEyazGJ8uF4P89+gbVbmkZeJEYN7bo7JikN
	 x5RFRYJPFDo7yp3obV6DJEtkiwxhWX02WINTxAIt0fQYvu8vb4Vgd3TABhGsLbLdpI/fX
	 FKs8DAiQlApI0sYfakk3CCGYXvQa5OrvJVV51MYEyufJrMvMXaREgzSInzqEGvqzMM9yL
	 6l9+z2eVOCABAGeUcgaFp/Shwn/TIkkkSFSHf03EOUV0ImId63+TVtGSqypCgKh6WTg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=a8Jn6bum;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A6B4606A688
	for <virtualization@lists.linux.dev>; Wed, 30 Dec 2026 06:47:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=a8Jn6bum
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C453D1F000D9;
	Wed, 30 Dec 2026 06:47:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798613231;
	bh=4SS8URtfMDpcOBjNMoNxvxfIPkMyslGuuEbEZKAdsmk=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=a8Jn6bumPyXmZrAc+9mkI1pvwGCbCsyokWLnFMZusNWP1a66bGmnSQk8xuBdHNMZ7
	 Pcv0xI0rxPqaGlFP9OGOk5q24HFjwEpObxjZ5BKQw6IDAFDeX+GxEuvR2V1uZcn4gO
	 +FipyzBixuHdWP7uqAdfUxuo8ZVs+ldWVKa/pms0Ne+A7u9WqNxTiOhpuTjw80wzt/
	 123xtcGHaTYryz+gPgArrqvwC6LOmYSSLGFY9PKG/Tzec3WfEG+TCxbMcB9Brw8Z5Y
	 poQ4isNatR3QlqqhVNXvOI4rqUAaYzXcirCq8enUSl4kZX+0reWfGwOyozs7IoJkWK
	 JgeDFZM5z88Hw==
Message-ID: <sashiko-outbox-292386@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 00/25] drm/msm/dcp: Add Qualcomm DCP display support
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jayant Shekhar" <jayant.shekhar@oss.qualcomm.com>
Cc: virtualization@lists.linux.dev, "Michael S. Tsirkin" <mst@redhat.com>, "Eugenio
 Perez" <eperezma@redhat.com>
In-Reply-To: <20261230-jshekhar-dcp-v4-v5-0-a036104d5bbf@oss.qualcomm.com>
References: <20261230-jshekhar-dcp-v4-v5-0-a036104d5bbf@oss.qualcomm.com>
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
Date: Wed, 30 Dec 2026 06:47:10 +0000

Sashiko has finished reviewing this 25-patch series:

- Patches 19 and 20: no issues found.
- Patch 1 ("virtio: Add vendor-specific device ID"): 2 potential issues
  (2 Medium)
- Patch 2 ("dt-bindings: virtio: mmio: add iommu-ranges"): 4 potential
  issues (2 Medium, 2 Low)
- Patch 3 ("dt-bindings: display: msm: Add Qualcomm DCP"): 13 potential
  issues (7 Medium, 6 Low)
- Patch 4 ("drm/msm/dcp: Add HFI packet helpers"): 10 potential issues
  (2 Medium, 8 Low)
- Patch 5 ("drm/msm/dcp: Add HFI device definitions"): 1 potential issue
  (1 Low)
- Patch 6 ("drm/msm/dcp: Add HFI display definitions"): 5 potential
  issues (5 Low)
- Patch 7 ("drm/msm/dcp: Add HFI panel definitions"): 2 potential issues
  (2 Low)
- Patch 8 ("drm/msm/dcp: Add HFI VirtIO transport"): 17 potential issues
  (9 Medium, 8 Low)
- Patch 9 ("drm/msm/dcp: Handle asynchronous HFI responses"): 2
  potential issues (2 Medium)
- Patch 10 ("drm/msm/dcp: Add generic HFI display commands"): 8
  potential issues (3 Medium, 5 Low)
- Patch 11 ("drm/msm/dcp: Add HFI DSI and panel commands"): 8 potential
  issues (1 High, 4 Medium, 3 Low)
- Patch 12 ("drm/msm/dcp: Add DCP CRTCs"): 15 potential issues (2 High,
  9 Medium, 4 Low)
- Patch 13 ("drm/msm/dcp: Add DCP planes"): 27 potential issues (2 High,
  18 Medium, 7 Low)
- Patch 14 ("drm/msm/dcp: Route HFI display events"): 9 potential issues
  (3 High, 2 Medium, 4 Low)
- Patch 15 ("drm/msm/dcp: Add DCP encoder"): 1 potential issue (1 Low)
- Patch 16 ("drm/msm/dcp: Add DCP DSI host and panel support"): 23
  potential issues (5 High, 13 Medium, 5 Low)
- Patch 17 ("drm/msm/dcp: Integrate the DSI bridge with KMS"): 7
  potential issues (2 High, 4 Medium, 1 Low)
- Patch 18 ("drm/msm/dcp: Register DCP display pipeline"): 18 potential
  issues (8 High, 9 Medium, 1 Low)
- Patch 21 ("drm/msm/dcp: Add DCP IPCC power notification driver"): 4
  potential issues (3 Medium, 1 Low)
- Patch 22 ("drm/msm/dcp: Add DCP VirtIO driver"): 22 potential issues
  (8 High, 11 Medium, 3 Low)
- Patch 23 ("drm/msm: Support KMS backends without a display IRQ"): 1
  potential issue (1 Medium)
- Patch 24 ("drm/msm: Register the DCP backend"): 15 potential issues (5
  High, 10 Medium)
- Patch 25 ("arm64: dts: qcom: hawi: Add DCP support"): 12 potential
  issues (2 High, 6 Medium, 4 Low)

Detailed reviews have been sent as separate replies to patches 1-18 and
21-25.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261230-jshekhar-d=
cp-v4-v5-0-a036104d5bbf@oss.qualcomm.com
