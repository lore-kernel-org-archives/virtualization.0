Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797510395;
	b=orVkhUUQXuG8uvHsdqZGzRIyFQzN+Dxd/wDOEnM0BZ5rlFK3RMysZXExva6PbK4TS+Mf
	 wRW79J+SiNoBCz1LYJQlqpwZwn+o2J9kkPbw1DSTWCbseDENlTxkjcL95+MoNosbT3wNA
	 bJTHtY39uDYd8DS5lUSWqdCxamZ+ryG6gDANBlMjpCLTQ9xqvX2zfrGvBOopMv7WmiT3c
	 FoD37l5oOwH2fUcbNLFJpC/uxX7Lcc2Yxqf6EplPMh54EHB9jC2CFidixijarh5OB39SX
	 OLnaKH9QbztOu+K4nJHl4gi7KGiob1qK4dIgiEiDVyRAQsb79fQlMZ2WfgEnf0st6Vw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797510395;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding;
	bh=/UKM9VwzFTjXoBLq2a8vSWUOGrVzo0mpSrz3Za8a65M=;
	b=j9Mp0Tjr17opE697qZ4rjMK2U3MCQTgstuCxrdnCd9VOYRliB2URw3+LJd68OVxyUFSn
	 WgqW9lU7Yfw0OxVIbJDSgDM6JEBJoPab28dCZK8ZWZIcz44kOfy35oh9bliSmdwzqoxam
	 cEK7lCkdMie8l/QReq5w2s00Ljlh+0NnRROj1waxheqGAL+YqHfol4Su8mjTQzYu5q5hR
	 Ao3wB7d52kkhSWSyXsPtJ8GQpyIsWEVsdTvIQq/mI7TGtaGKDlGR22xGvFTKejCqV2KP8
	 Gl33KiAar2kubZszRyASjiMMTR3O35Jea62nkRZi1/ZYGHt5X4xCE0CLgp6zRBSAyDA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Y9QRyyyo;
	arc=none smtp.remote-ip=209.85.128.42
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C44CD606A329
	for <virtualization@lists.linux.dev>; Thu, 17 Dec 2026 12:26:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C44CD606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Y9QRyyyo
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4bbd2c5931bso4738135e9.2
        for <virtualization@lists.linux.dev>; Thu, 17 Dec 2026 04:26:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797510393; x=1798115193; darn=lists.linux.dev;
        h=content-transfer-encoding:content-disposition:content-type
         :mime-version:references:in-reply-to:message-id:date:subject:cc:to
         :from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=/UKM9VwzFTjXoBLq2a8vSWUOGrVzo0mpSrz3Za8a65M=;
        b=Y9QRyyyorroGsA8LUGICUdF/MRlH3GBs95gLuKuj7HWfthT4d3uUzAameCaTafRJtm
         9lGaT88CGSbAQA8x3DXh4md8mxGoERkPGtZu7Ht0Zm/Ol4Dpqxr1Eje4QKEg+0nl2KOK
         YsY5lA++jquEllkaWEG8G1hMqlkKRrr5k0lsjJFTRG2jx6Dld4HCH3oNOSgiMZxbaIdV
         33Nr53XT//2JrCNSryBKDOwPLdq8aywEJNc5C35U99LzTaBQgOzuJnCB3NyDtNMq1Yh3
         ZEeZzsAnoQV4nrk8zspv898mBnA/niqI6s/bFzVWFBXgwlXsBnAGdmIV616tDR/pzJiC
         ADFw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797510393; x=1798115193;
        h=content-transfer-encoding:content-disposition:content-type
         :mime-version:references:in-reply-to:message-id:date:subject:cc:to
         :from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=/UKM9VwzFTjXoBLq2a8vSWUOGrVzo0mpSrz3Za8a65M=;
        b=OeWbvWkcsFuOQtwpbqSMoIS0NQWFzNZoL2gic9ksJ1NO5XD3XbzRyn1G3cbe4m3uOq
         Sl7FVff+xarb3S1MlbqRQtVAh7rmIhU100QRzrf+jHYxJfAVIy3mI9ujX/3P+x241kSl
         dcIABARD+24GRSzItXGxlHNiQYFkfaeii6csSlKkbknaoJeqi38EKa6+gwQW45MtX+cO
         Thn6qmfURKBD2WkfhxJMpkJtEKUlOhgZd1Qfz7DXwZASFefly3P5VzjM1GX23RtY4qHy
         a/cDPm8K0KYhmyglrWIXPw42QAtL1+kPZslEhBiw+sWvITu5wW2Xk4dDA4CmWBtiQoZr
         taBg==
X-Forwarded-Encrypted: i=1; AL+hErEwBpr7Yka9vyAM9WX0713y6rNriQH+alRwJ/COiakQ7sPx93oq5OyfYKEofVK+IN2Mtr3XdcJpjenJOc/uvA==@lists.linux.dev
X-Gm-Message-State: AB4q+uEg91nrzdbTs6MGh7GzpSUSjiqLspTJ6P4YwRo1HJz0b1PkeDvm
	VQC+FRjmH+DmUcdC+V8mogrnVYpJN27YUP4qq2W2ajj74uPww563+shg
X-Gm-Gg: AZFdTZcu2yF54+SNdP1/0HNwim5zmDLAGK66QiP/BoriMFCguUw9oZH4webCioV9MZ6
	Ng6e5m9I7YsQmrYfwMDClQkBl3xgvxpXvJ3FrwQT18LaWxn8xlgRrlMy9eSUlSZcrmaqcg7JEtM
	JI0Hh5xozkelSzVlfux72+iw7RkWbukRJvYMk9R+nTNGV5RiidhUgw7xufanszUSxzeMkqien2L
	RY+NsuGZW3SILn5FdMunNSa7RKJ2RKS8Svj3LxxT0O4m1rHVCvYW8U0jOylvzGGjUS61rK2P8f7
	9YwK6aYzT0itpygzchQjk5fYJn6diJNxYxcAuZ5tApVz1MOmk+VE3DYXGBI5tqJEdvYCOPbz1QN
	tlm7OR1C46XoMTadHzEojLPoG659DRIgS+zmC25FOgawF3P+fo36rWyPbyCu7hRyZOiVRhgcObp
	UmlN9KKHsSvKRpCX9zg8mOJ1UdnVfraCiAk+f07ATFbBlvDozgaC3bxXN0b3C9xCXibcj6EEJ47
	Ai5th6oJNsds3qo3JvtA7/anteNLTTluzLxPYWYJJwc45oxhVh+jq3EbjHt4w5oVBODZ9cKGHHH
	pm2u4MRji82IrIWCbHnVZmoggibA0m782V5s12pAeMN5ULvHh2tkcw==
X-Received: by 2002:a05:600c:384f:b0:4bb:6814:7391 with SMTP id 5b1f17b1804b1-4bd9e116e16mr32399125e9.25.1797510392944;
        Thu, 17 Dec 2026 04:26:32 -0800 (PST)
Received: from ArchOarora ([95.179.249.152])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5bf52882sm12613559f8f.32.2026.12.17.04.26.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 04:26:32 -0800 (PST)
From: Oarora Etimis <oaroraetimis@gmail.com>
To: Mario Limonciello <superm1@kernel.org>
Cc: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	Alex Deucher <alexander.deucher@amd.com>,
	Christian =?utf-8?B?S8O2bmln?= <christian.koenig@amd.com>,
	Jani Nikula <jani.nikula@linux.intel.com>,
	Joonas Lahtinen <joonas.lahtinen@linux.intel.com>,
	Rodrigo Vivi <rodrigo.vivi@intel.com>,
	Tvrtko Ursulin <tursulin@ursulin.net>,
	Matthew Brost <matthew.brost@intel.com>,
	Thomas =?utf-8?Q?Hellstr=C3=B6m?= <thomas.hellstrom@linux.intel.com>,
	Lyude Paul <lyude@redhat.com>,
	Danilo Krummrich <dakr@kernel.org>,
	Zack Rusin <zack.rusin@broadcom.com>,
	Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>,
	David Airlie <airlied@redhat.com>,
	Gerd Hoffmann <kraxel@redhat.com>,
	Dmitry Osipenko <dmitry.osipenko@collabora.com>,
	Gurchetan Singh <gurchetansingh@chromium.org>,
	Chia-I Wu <olvaffe@gmail.com>,
	Louis Chauvet <louis.chauvet@bootlin.com>,
	Haneen Mohammed <hamohammed.sa@gmail.com>,
	Melissa Wen <melissa.srw@gmail.com>,
	Min Ma <mamin506@gmail.com>,
	Lizhi Hou <lizhi.hou@amd.com>,
	Oded Gabbay <ogabbay@kernel.org>,
	Miguel Ojeda <ojeda@kernel.org>,
	Boqun Feng <boqun@kernel.org>,
	Gary Guo <gary@garyguo.net>,
	=?utf-8?B?QmrDtnJu?= Roy Baron <bjorn3_gh@protonmail.com>,
	Benno Lossin <lossin@kernel.org>,
	Andreas Hindborg <a.hindborg@kernel.org>,
	Alice Ryhl <aliceryhl@google.com>,
	Trevor Gross <tmgross@umich.edu>,
	Daniel Almeida <daniel.almeida@collabora.com>,
	Tamir Duberstein <tamird@kernel.org>,
	Alexandre Courbot <acourbot@nvidia.com>,
	Onur =?utf-8?B?w5Z6a2Fu?= <work@onurozkan.dev>,
	Lijo Lazar <lijo.lazar@amd.com>,
	Ian Forbes <ian.forbes@broadcom.com>,
	linux-kernel@vger.kernel.org,
	dri-devel@lists.freedesktop.org,
	amd-gfx@lists.freedesktop.org,
	intel-gfx@lists.freedesktop.org,
	intel-xe@lists.freedesktop.org,
	nouveau@lists.freedesktop.org,
	virtualization@lists.linux.dev,
	spice-devel@lists.freedesktop.org,
	rust-for-linux@vger.kernel.org,
	nova-gpu@lists.linux.dev
Subject: Re: [PATCH v3 10/14] drm/vkms: report the device type
Date: Thu, 17 Dec 2026 13:26:14 +0100
Message-ID: <ayPU3gowgWOdwRrv@Oarora>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216-amd-staging-drm-next-v3-10-d86f404866f2@kernel.org>
References: <20261216-amd-staging-drm-next-v3-0-d86f404866f2@kernel.org> <20261216-amd-staging-drm-next-v3-10-d86f404866f2@kernel.org>
X-Mailing-List: virtualization@lists.linux.dev
List-Id: <virtualization.lists.linux.dev>
List-Post: <mailto:virtualization@lists.linux.dev>
List-Help: <mailto:virtualization+help@lists.linux.dev>
List-Subscribe: <mailto:virtualization+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:virtualization+unsubscribe@lists.linux.dev>
List-Owner: <mailto:virtualization+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit

On Wed, Dec 16, 2026 at 11:52:53PM -0600, Mario Limonciello wrote:
> Set the DRM device type via drm_dev_set_type() so that the generic
> dev_type sysfs attribute reports the device as virtual.
> 
> Signed-off-by: Mario Limonciello <superm1@kernel.org>
> ---
>  drivers/gpu/drm/vkms/vkms_drv.c | 2 ++
>  1 file changed, 2 insertions(+)
> 
> diff --git a/drivers/gpu/drm/vkms/vkms_drv.c b/drivers/gpu/drm/vkms/vkms_drv.c
> index f851cef4ffa68..56984725a4e5f 100644
> --- a/drivers/gpu/drm/vkms/vkms_drv.c
> +++ b/drivers/gpu/drm/vkms/vkms_drv.c
> @@ -201,6 +201,8 @@ int vkms_create(struct vkms_config *config)
>  
>  	vkms_config_register_debugfs(vkms_device);
>  
> +	drm_dev_set_type(&vkms_device->drm, DRM_DEV_TYPE_VIRTUAL);
> +
>  	ret = drm_dev_register(&vkms_device->drm, 0);
>  	if (ret)
>  		goto out_devres;
> 
> -- 
> 2.53.0
> 

Reviewed-by: Oarora Etimis <oaroraetimis@gmail.com>
