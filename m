Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797486796;
	b=riO65jbUdCC91S01F0mScBtUs6/BY+h6g1ia/Jy7K6O9fEAlhr+qMehMRqVbzKHHtSYc
	 N6lPcNnxY3SWLsz70WNPB0zPZy4Rw8bIDzUCNwBq6lZYOsplSVKIEq9ivtw102wYBitsf
	 ZHxwjs0lJtcpUvZ4UH237ZCYCcvgx+Lbg8DE+jmFnLPl4vB3nHJjrMlTruTLkKfSRL3QR
	 P2amfCe6bUm19aZXsLf2SRQ8MFiaHMRJ4iwRMXwkAV3Kek5atzvxJkBW9LGWv+x+IAHfJ
	 rg4G0cG7hXlAsVSK7WHZxw92VOacXhaoy/snV3Xnehakz22AHKlu2G+2+PZhYoB7zAQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797486796;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer;
	bh=FwoNRgNCqAjRlWMQpawFfrbgLMS/90TQTRjGlGfDiys=;
	b=B8oHEQ56GjC9ITEQWqLFHxAddARGoWEDVH1gyEAUx8GZ3s3jkZlIZBxb7El3e+5Jkupg
	 r/+kJ4qhupTUfL2SBPO5Aj21vgL1xpTXyvTLmgdePmrDsUubCLLhCNcYKtfWackgIMk5m
	 ntVjzV6iiXQ4lfZhlrubX5HFdQSJGrnDYVzCLSIDLCddAri7gFdcJXTkJMAeoHpsn+uJz
	 sLsizIiLJzrHWVMEK3QsdwDpFz4QhmJheA3p/gVQDxnafb7xypFmeJKJXobMrIw98XzJm
	 eaHzFJlX7it8UXO24zU6gcJRrfsl1p20ZCUaoK4DPBnvkTpEgyWrtQbAq5TuVYC+8JA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PRaeErad;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4BE7C606A32C;
	Thu, 17 Dec 2026 05:53:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PRaeErad
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 97A971F01566;
	Thu, 17 Dec 2026 05:53:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797486795;
	bh=FwoNRgNCqAjRlWMQpawFfrbgLMS/90TQTRjGlGfDiys=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=PRaeEradL8eMePvx64cEe9nyCmgHn4v0radRseMV3RgGfvkj42hUnFFiVeQuTASvl
	 5zbXnzJyw5oXlnfdaqcR5vY4B4CqA+XapcbIXe1d0IPcrRpLfSBWNbxxcHGQBh64I7
	 2Ry1B2FrZv5+SR9xfr4QlS3ZiD1gzy35l1to6CbvLlvoIOPLKSlyXj0QF/APxXVYZ8
	 QS8ka4eGnAsRyY7vsn4m6qCKzjPEzUCEEgNpkADXhrUQ1UsMfKb3kPYKgr0+Rxm7Hi
	 ygjyt6fecYHgcJ1uxHh/Rxvcx+vAXzB2mtF9Obiu1WRzfnngodlGdA+PVCJLCHMkKA
	 CsZBmoOICShJg==
From: Mario Limonciello <superm1@kernel.org>
Date: Wed, 16 Dec 2026 23:52:45 -0600
Subject: [PATCH v3 02/14] drm/amdgpu: report the device type
X-Mailing-List: virtualization@lists.linux.dev
List-Id: <virtualization.lists.linux.dev>
List-Post: <mailto:virtualization@lists.linux.dev>
List-Help: <mailto:virtualization+help@lists.linux.dev>
List-Subscribe: <mailto:virtualization+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:virtualization+unsubscribe@lists.linux.dev>
List-Owner: <mailto:virtualization+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261216-amd-staging-drm-next-v3-2-d86f404866f2@kernel.org>
References: <20261216-amd-staging-drm-next-v3-0-d86f404866f2@kernel.org>
In-Reply-To: <20261216-amd-staging-drm-next-v3-0-d86f404866f2@kernel.org>
To: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Alex Deucher <alexander.deucher@amd.com>, 
 =?utf-8?q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>, 
 Jani Nikula <jani.nikula@linux.intel.com>, 
 Joonas Lahtinen <joonas.lahtinen@linux.intel.com>, 
 Rodrigo Vivi <rodrigo.vivi@intel.com>, 
 Tvrtko Ursulin <tursulin@ursulin.net>, 
 Matthew Brost <matthew.brost@intel.com>, 
 =?utf-8?q?Thomas_Hellstr=C3=B6m?= <thomas.hellstrom@linux.intel.com>, 
 Lyude Paul <lyude@redhat.com>, Danilo Krummrich <dakr@kernel.org>, 
 Zack Rusin <zack.rusin@broadcom.com>, 
 Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>, 
 David Airlie <airlied@redhat.com>, Gerd Hoffmann <kraxel@redhat.com>, 
 Dmitry Osipenko <dmitry.osipenko@collabora.com>, 
 Gurchetan Singh <gurchetansingh@chromium.org>, 
 Chia-I Wu <olvaffe@gmail.com>, Louis Chauvet <louis.chauvet@bootlin.com>, 
 Haneen Mohammed <hamohammed.sa@gmail.com>, 
 Melissa Wen <melissa.srw@gmail.com>, Oarora Etimis <oaroraetimis@gmail.com>, 
 Min Ma <mamin506@gmail.com>, Lizhi Hou <lizhi.hou@amd.com>, 
 Oded Gabbay <ogabbay@kernel.org>, Miguel Ojeda <ojeda@kernel.org>, 
 Boqun Feng <boqun@kernel.org>, Gary Guo <gary@garyguo.net>, 
 =?utf-8?q?Bj=C3=B6rn_Roy_Baron?= <bjorn3_gh@protonmail.com>, 
 Benno Lossin <lossin@kernel.org>, Andreas Hindborg <a.hindborg@kernel.org>, 
 Alice Ryhl <aliceryhl@google.com>, Trevor Gross <tmgross@umich.edu>, 
 Daniel Almeida <daniel.almeida@collabora.com>, 
 Tamir Duberstein <tamird@kernel.org>, 
 Alexandre Courbot <acourbot@nvidia.com>, 
 =?utf-8?q?Onur_=C3=96zkan?= <work@onurozkan.dev>
Cc: Mario Limonciello <superm1@kernel.org>, Lijo Lazar <lijo.lazar@amd.com>, 
 Ian Forbes <ian.forbes@broadcom.com>, linux-kernel@vger.kernel.org, 
 dri-devel@lists.freedesktop.org, amd-gfx@lists.freedesktop.org, 
 intel-gfx@lists.freedesktop.org, intel-xe@lists.freedesktop.org, 
 nouveau@lists.freedesktop.org, virtualization@lists.linux.dev, 
 spice-devel@lists.freedesktop.org, rust-for-linux@vger.kernel.org, 
 nova-gpu@lists.linux.dev
X-Mailer: b4 0.16.0

Set the DRM device type via drm_dev_set_type() so that the generic
dev_type sysfs attribute reports whether the device is an APU or a
discrete GPU.  The type comes from the AMD_IS_APU flag.

Reviewed-by: Christian König <christian.koenig@amd.com>
Signed-off-by: Mario Limonciello <superm1@kernel.org>
---
 drivers/gpu/drm/amd/amdgpu/amdgpu_drv.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_drv.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_drv.c
index 3e5634de077f1..a969193cfeada 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_drv.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_drv.c
@@ -2498,6 +2498,9 @@ static int amdgpu_pci_probe(struct pci_dev *pdev,
 	if (ret)
 		goto err_pci;
 
+	drm_dev_set_type(ddev, adev->flags & AMD_IS_APU ?
+			 DRM_DEV_TYPE_INTEGRATED : DRM_DEV_TYPE_DISCRETE);
+
 retry_init:
 	ret = drm_dev_register(ddev, flags);
 	if (ret == -EAGAIN && ++retry <= 3) {

-- 
2.53.0

