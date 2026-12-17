Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.251.105.195
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797500970;
	b=ACOZAu3LswptXW8zFigiuLFqUxEuyQdAsx7MkdiiYljvJgtPnqUfcJbCae203W77/DXT
	 CPLtzOIwnM83U1fVt+cxH5tFCkXH82qaD1k5bBkQux2/yqPtCu/WeJ4G4ZUlwC5dLp3D9
	 p5NYJQvN8Lx8zhcOJbJ4BbgfvFoAnJRHWmcoGLLnW0lHIpy+C101GkxTHBQRatU6MFxuB
	 AWKVWZx61rOL9CH7bkmXHUYrKhL2DJITVe/NPbqdCEao9jhxjHcIw6uTendLIsLABI4c5
	 jXyqcacPot/nE4NLPDuZ/uGlerASHKerVpOYCBwpcC6qLOlIIu2cQNrhhdjg/u6VESA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797500970;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=Zo9NZLbiaJK4hUdOKzkfIjTYnkOczr2DA6wLEsLBwIc=;
	b=A8OPZeJze3EYcfK5139EsWZKcR7lCKWtStGZu1rRJPAuNTzevRnBBP/mwZEgJGTPZfzu
	 /+PTlMk9N4oJGsg4GsWPRf3KF7A3JmVv/Xy7l9MUNnxuoCJ3ZlwhWy4XdyRcv9zM8ktPD
	 s0jvNtuhwt4DcehLsQMqc2KW5TZE1141JcU61daxXsJRf4YcT1qgBVPQR6PBTbR1J8qPX
	 ro+i2DYPKDKiAC9kSajP3l4mAErXC14NdjkNCwiGbXx0J8caSVhOChIFmAoW/RHtX0lIu
	 xoWwNea6rKkMLs+0+e2A55heijDgehkCU9k/6kR6tNhWuJQbyUunc8n0RcSvsX/nT+w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=collabora.com;
	spf=pass smtp.mailfrom=collabora.com;
	dkim=pass header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=HotsTgqT;
	arc=none smtp.remote-ip=148.251.105.195
Received: from bali.collaboradmins.com (bali.collaboradmins.com [148.251.105.195])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 85B79606A31D
	for <virtualization@lists.linux.dev>; Thu, 17 Dec 2026 09:49:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 85B79606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=collabora.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=collabora.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=HotsTgqT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=collabora.com;
	s=mail; t=1797500967;
	bh=s9j6cvpT40hpZKGRF9oOpr3SZKI+a1Kn+RJVcszXJlI=;
	h=From:To:Cc:Subject:Date:From;
	b=HotsTgqTtvTnbA6A7aahQslcBfyJqrS+1USgszUFonoUu/EHE9uvTtDYbV/WOOM+5
	 Sc9rFdd7LibQxG6rF66/3lD8js34L0Kc5q3hbCmT+P+m6HkGXcS1qXqCDoek/+Yby0
	 fruBuXG+BvVPqtIejPOFSEf7mJ67ADkk6lXoEYMvyH0Uy7bF3apofN02vwO41xEhSC
	 BJMwAJIXxeIAcpr8DsCi6DQtBttAFkqheiTxHxPEFtRoDxPS5o4QkU7eO+AiwUsFto
	 MnEgUB7COnhgDe7peKa1vzgEpPJukecsL5dklzgu6BYdGxL7BvlMwapjz8ezzxlX9U
	 4fm/L1csLb4/w==
Received: from vignesh-thinkpad.. (unknown [100.64.0.157])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: vignesh)
	by bali.collaboradmins.com (Postfix) with ESMTPSA id D21E217E0311;
	Thu, 17 Dec 2026 10:49:23 +0100 (CET)
From: Vignesh Raman <vignesh.raman@collabora.com>
To: dri-devel@lists.freedesktop.org
Cc: daniels@collabora.com,
	valentine.burley@collabora.com,
	helen.fornazier@gmail.com,
	airlied@gmail.com,
	simona.vetter@ffwll.ch,
	dmitry.baryshkov@oss.qualcomm.com,
	lumag@kernel.org,
	robdclark@gmail.com,
	robin.clark@oss.qualcomm.com,
	linux-mediatek@lists.infradead.org,
	linux-amlogic@lists.infradead.org,
	linux-rockchip@lists.infradead.org,
	amd-gfx@lists.freedesktop.org,
	linux-arm-msm@vger.kernel.org,
	freedreno@lists.freedesktop.org,
	intel-gfx@lists.freedesktop.org,
	virtualization@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: [PATCH v1 0/2] drm/ci: remove rk3399 jobs and uprev mesa
Date: Thu, 17 Dec 2026 15:19:09 +0530
Message-ID: <20261217094916.3260449-1-vignesh.raman@collabora.com>
X-Mailer: git-send-email 2.47.3
X-Mailing-List: virtualization@lists.linux.dev
List-Id: <virtualization.lists.linux.dev>
List-Post: <mailto:virtualization@lists.linux.dev>
List-Help: <mailto:virtualization+help@lists.linux.dev>
List-Subscribe: <mailto:virtualization+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:virtualization+unsubscribe@lists.linux.dev>
List-Owner: <mailto:virtualization+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

This series removes the rk3399-gru-kevin jobs from drm-ci, as these
devices have been retired from the LAVA lab and uprev mesa.

Pipeline: https://gitlab.freedesktop.org/vigneshraman/msm/-/pipelines/1824016
MR: https://gitlab.freedesktop.org/drm/msm/-/merge_requests/261

Vignesh Raman (2):
  drm/ci: Remove rk3399 jobs
  drm/ci: uprev mesa

 drivers/gpu/drm/ci/build.sh                   |   3 +-
 drivers/gpu/drm/ci/build.yml                  |  24 +--
 drivers/gpu/drm/ci/container.yml              |   8 +
 drivers/gpu/drm/ci/gitlab-ci.yml              |  18 +-
 drivers/gpu/drm/ci/image-tags.yml             |   6 +-
 drivers/gpu/drm/ci/test.yml                   |  21 --
 .../gpu/drm/ci/xfails/amdgpu-stoney-fails.txt |  11 +-
 drivers/gpu/drm/ci/xfails/i915-amly-fails.txt |   6 +-
 drivers/gpu/drm/ci/xfails/i915-amly-skips.txt |   1 +
 drivers/gpu/drm/ci/xfails/i915-glk-fails.txt  |  27 +--
 drivers/gpu/drm/ci/xfails/i915-glk-skips.txt  |   1 +
 drivers/gpu/drm/ci/xfails/i915-jsl-fails.txt  |   8 +-
 drivers/gpu/drm/ci/xfails/i915-jsl-skips.txt  |   1 +
 drivers/gpu/drm/ci/xfails/i915-tgl-fails.txt  |   1 -
 drivers/gpu/drm/ci/xfails/i915-tgl-skips.txt  |   2 +
 drivers/gpu/drm/ci/xfails/i915-whl-fails.txt  |  14 +-
 drivers/gpu/drm/ci/xfails/i915-whl-skips.txt  |   1 +
 .../drm/ci/xfails/mediatek-mt8183-fails.txt   |  17 +-
 .../drm/ci/xfails/msm-sm8350-hdk-fails.txt    |   4 +
 .../drm/ci/xfails/panfrost-rk3399-fails.txt   |   3 -
 .../drm/ci/xfails/panfrost-rk3399-flakes.txt  |   6 -
 .../drm/ci/xfails/panfrost-rk3399-skips.txt   |  27 ---
 .../drm/ci/xfails/rockchip-rk3288-fails.txt   |   3 +-
 .../drm/ci/xfails/rockchip-rk3399-fails.txt   |  76 --------
 .../drm/ci/xfails/rockchip-rk3399-flakes.txt  | 181 ------------------
 .../drm/ci/xfails/rockchip-rk3399-skips.txt   |  26 ---
 .../drm/ci/xfails/virtio_gpu-none-fails.txt   |  21 +-
 drivers/gpu/drm/ci/xfails/vkms-none-fails.txt |   6 +-
 28 files changed, 84 insertions(+), 439 deletions(-)
 delete mode 100644 drivers/gpu/drm/ci/xfails/panfrost-rk3399-fails.txt
 delete mode 100644 drivers/gpu/drm/ci/xfails/panfrost-rk3399-flakes.txt
 delete mode 100644 drivers/gpu/drm/ci/xfails/panfrost-rk3399-skips.txt
 delete mode 100644 drivers/gpu/drm/ci/xfails/rockchip-rk3399-fails.txt
 delete mode 100644 drivers/gpu/drm/ci/xfails/rockchip-rk3399-flakes.txt
 delete mode 100644 drivers/gpu/drm/ci/xfails/rockchip-rk3399-skips.txt

-- 
2.47.3

