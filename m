Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.17
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796425961;
	b=k8gngwCkVTaPX6NXBdWVlXGffDIdU9rCsLFMqrY1ZTtVZO6WIavlQ0YfccFg8vTfRV+z
	 o1nxwjzT1d+uvBn/e7G6fS70dvZ2p4/Tw7Y9JZ8hLTWKCnZEarM5EeTzUKXOlzPFivDxf
	 32GMothrL6AW4BPz7/md8MuXCu4pv/v1soMSUTP+gVwcJAAbwvJY5U6W6NJ8tA0RniMns
	 4VKvYRgGre4oRMW7QWJlnuBWz7ZNKDno6Wi1PTXMKW9ElZPOgF2AhglS9qTTY97EuDSly
	 WTXYH3sZIUnCh/udYzLhP7FRO6UZdyzEC5FLw0/LnFH3TtPb4TXdebeK9QewTp0R/FQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796425961;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:Content-Transfer-Encoding:In-Reply-To:
	 X-Patchwork-Hint:Organization;
	bh=FXAVSUUMPn2QIYseUfalE/Q7Gb+d8RpvlGzXp9VhnAk=;
	b=rpYDfVRTsfKdwRC42PIePlyiWeH6JCTRT9vxYpMW93aGf102KfTzoiktPDL8+4GmGRLC
	 yerXEqapw9zCmeAouJGjh6MGpw+I8q9yiBTlQf3/8cIvMF9au+biozkaQ/MyjDQpYR6T5
	 HAiPcmS4VReiuhMnRg5n6BEAokn6dIMWW+MfUc9C/4YZK06lkiN2jVGYOuRuGtzX5yETm
	 EADKpL7HtAztPZo54g6EjX6UjG75YlGIyg0NNGlHOVGZTwF6PVFI9hCo7N7TdsrlUmlSX
	 1/qdQe0jx4F1mU8kRgMcqqnr2/7rpOEWmUNTAJpcxIwqVe49V2wpCinnk6VxQGGhlAg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b="WO/jOls1";
	arc=none smtp.remote-ip=198.175.65.17
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 89147606A322
	for <virtualization@lists.linux.dev>; Fri,  4 Dec 2026 23:12:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 89147606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=WO/jOls1
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796425961; x=1827961961;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:content-transfer-encoding:in-reply-to;
  bh=FXAVSUUMPn2QIYseUfalE/Q7Gb+d8RpvlGzXp9VhnAk=;
  b=WO/jOls136JIRXwilewzksHmOtShkLP/F+2t/oA0KLFEEOdCLYbIZct7
   ge00u2b2AZTy8tzuDLg5XQ+GAVxyfk7XG/1df91L+V9NZydFyEX6Kd2NH
   Z35jcXPwgYkeqBHTBKyvpxxmSKRW5UDR5jX9n9+xY/Q1jPMUBqng4nvpD
   VX8Bz1FxMbTVt1QUZ5CWmNIVR5MlHxnT4v0nG3X6nqjXPh8HeHWl0c8Zs
   nVNGLXjATFXoum2AXd8yp4YGk9DYKsQaxg6vehbFzaBMSq/Y4Wc/0jLdE
   ZQ20fG7kX1+kXlY85+plCgiq5BIh/WIR0S89WBNr6AltZgsg/5vhiXRgE
   A==;
X-CSE-ConnectionGUID: c+HsZXp4TiKB/pc/FBDRVw==
X-CSE-MsgGUID: q2qjqkv1SZ6fZ72+FIsMBg==
X-IronPort-AV: E=McAfee;i="6800,10657,11986"; a="5428420"
X-IronPort-AV: E=Sophos;i="6.29,79,1794902400"; 
   d="scan'208";a="5428420"
Received: from fmviesa006.fm.intel.com ([10.60.135.146])
  by orvoesa109.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 04 Dec 2026 15:12:40 -0800
X-CSE-ConnectionGUID: ncQA5seXROOAphdbiNIa/g==
X-CSE-MsgGUID: 0+owvK/yRp6XB8exo6BO0g==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,79,1794902400"; 
   d="scan'208";a="14520857"
Received: from amilburn-desk.amilburn-desk (HELO localhost) ([10.245.245.100])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 04 Dec 2026 15:12:32 -0800
Date: Sat, 5 Dec 2026 01:12:29 +0200
From: Ville =?iso-8859-1?Q?Syrj=E4l=E4?= <ville.syrjala@linux.intel.com>
To: Thomas Zimmermann <tzimmermann@suse.de>
Cc: mripard@kernel.org, maarten.lankhorst@linux.intel.com,
	airlied@redhat.com, airlied@gmail.com, simona@ffwll.ch,
	admin@kodeit.net, gargaditya08@proton.me, paul@crapouillou.net,
	jani.nikula@linux.intel.com, mhklkml@zohomail.com,
	zack.rusin@broadcom.com, bcm-kernel-feedback-list@broadcom.com,
	harry.wentland@amd.com, sunpeng.li@amd.com, siqueira@igalia.com,
	alexander.deucher@amd.com, rodrigo.vivi@intel.com,
	joonas.lahtinen@linux.intel.com, tursulin@ursulin.net,
	javierm@redhat.com, dmitry.osipenko@collabora.com,
	gurchetansingh@chromium.org, olvaffe@gmail.com,
	dri-devel@lists.freedesktop.org, linux-hyperv@vger.kernel.org,
	intel-gfx@lists.freedesktop.org, intel-xe@lists.freedesktop.org,
	linux-mips@vger.kernel.org, virtualization@lists.linux.dev,
	amd-gfx@lists.freedesktop.org
Subject: Re: [PATCH v5 07/15] drm/damage-helper: Do not alter damage clips on
 modeset, but ignore them
Message-ID: <axNGjVDqcPbrEbxf@intel.com>
References: <20260610152505.260172-1-tzimmermann@suse.de>
 <20260610152505.260172-8-tzimmermann@suse.de>
X-Mailing-List: virtualization@lists.linux.dev
List-Id: <virtualization.lists.linux.dev>
List-Post: <mailto:virtualization@lists.linux.dev>
List-Help: <mailto:virtualization+help@lists.linux.dev>
List-Subscribe: <mailto:virtualization+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:virtualization+unsubscribe@lists.linux.dev>
List-Owner: <mailto:virtualization+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20260610152505.260172-8-tzimmermann@suse.de>
X-Patchwork-Hint: comment
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs Bertel Jungin Aukio 5, 02600 Espoo, Finland

On Wed, Jun 10, 2026 at 05:18:23PM +0200, Thomas Zimmermann wrote:
> User space supplies rectangles for damage clipping in a plane property.
> For full mode sets, drivers still require a full plane update. In this
> case, leave the information as-is and set the ignore_damage_clips flag
> instead. The damage iterator will later ignore any damage information.
> 
> Leaving the damage information as-is might be helpful to drivers that
> benefit from this information even on full modesets (e.g., for cache
> management). It will also help with consolidating the damage-handling
> logic.
> 
> Also add a new unit test that evaluates the ignore_damage_clips flag. It
> sets two damage clips plus the flag and tests if the reported damage
> covers the entire framebuffer.
> 
> v5:
> - clear ignore_damage_clips in a separate patch (Javier)
> v4:
> - slightly reword the commit description
> 
> Signed-off-by: Thomas Zimmermann <tzimmermann@suse.de>
> Reviewed-by: Javier Martinez Canillas <javierm@redhat.com>
> Acked-by: Zack Rusin <zack.rusin@broadcom.com>
> ---
>  drivers/gpu/drm/drm_damage_helper.c           |  6 ++--
>  .../gpu/drm/tests/drm_damage_helper_test.c    | 28 +++++++++++++++++++
>  2 files changed, 30 insertions(+), 4 deletions(-)
> 
> diff --git a/drivers/gpu/drm/drm_damage_helper.c b/drivers/gpu/drm/drm_damage_helper.c
> index 74a7f4252ecf..945fac8dc27b 100644
> --- a/drivers/gpu/drm/drm_damage_helper.c
> +++ b/drivers/gpu/drm/drm_damage_helper.c
> @@ -78,10 +78,8 @@ void drm_atomic_helper_check_plane_damage(struct drm_atomic_commit *state,
>  		if (WARN_ON(!crtc_state))
>  			return;
>  
> -		if (drm_atomic_crtc_needs_modeset(crtc_state)) {
> -			drm_property_blob_put(plane_state->fb_damage_clips);
> -			plane_state->fb_damage_clips = NULL;
> -		}
> +		if (drm_atomic_crtc_needs_modeset(crtc_state))
> +			plane_state->ignore_damage_clips = true;

OK, so this part I like in that it stops clobbering the uapi state.

However what I was suggesting earlier that you could take this further
and just store the final merged damage into plane_state, at
which point drivers could just stop calling the merge() function
themselves. But maybe there's some reason that doesn't work for some
driver. Shrug.

Regardless this one is
Reviewed-by: Ville Syrjälä <ville.syrjala@linux.intel.com>

But for i915/xe I think we'll want to just hand roll it all. The
uapi damage is just a very early starting point for us, after which
the path forks into two completely separate directions (FBC vs. PSR),
each of which operate in various different hardware coordinate spaces.
Or that's my plan anyway, the current state of the code is not great.

>  	}
>  }
>  EXPORT_SYMBOL(drm_atomic_helper_check_plane_damage);
> diff --git a/drivers/gpu/drm/tests/drm_damage_helper_test.c b/drivers/gpu/drm/tests/drm_damage_helper_test.c
> index 0df2e1a54b0d..64f038a62ffe 100644
> --- a/drivers/gpu/drm/tests/drm_damage_helper_test.c
> +++ b/drivers/gpu/drm/tests/drm_damage_helper_test.c
> @@ -603,6 +603,33 @@ static void drm_test_damage_iter_damage_not_visible(struct kunit *test)
>  	KUNIT_EXPECT_EQ_MSG(test, num_hits, 0, "Should not return any damage.");
>  }
>  
> +static void drm_test_damage_iter_damage_ignore(struct kunit *test)
> +{
> +	struct drm_damage_mock *mock = test->priv;
> +	struct drm_atomic_helper_damage_iter iter;
> +	struct drm_property_blob damage_blob;
> +	struct drm_mode_rect damage[2];
> +	struct drm_rect clip;
> +	u32 num_hits = 0;
> +
> +	set_plane_src(&mock->old_state, 0, 0, 1024 << 16, 768 << 16);
> +	set_plane_src(&mock->state, 0, 0, 1024 << 16, 768 << 16);
> +	/* 2 damage clips, but ignore them. */
> +	set_damage_clip(&damage[0], 20, 30, 200, 180);
> +	set_damage_clip(&damage[1], 240, 200, 280, 250);
> +	set_damage_blob(&damage_blob, &damage[0], sizeof(damage));
> +	set_plane_damage(&mock->state, &damage_blob);
> +	mock->state.ignore_damage_clips = true;
> +	drm_atomic_helper_damage_iter_init(&iter, &mock->old_state, &mock->state);
> +	drm_atomic_for_each_plane_damage(&iter, &clip) {
> +		if (num_hits == 0)
> +			check_damage_clip(test, &clip, 0, 0, 1024, 768);
> +		num_hits++;
> +	}
> +
> +	KUNIT_EXPECT_EQ_MSG(test, num_hits, 1, "Should return full-framebuffer damage.");
> +}
> +
>  static struct kunit_case drm_damage_helper_tests[] = {
>  	KUNIT_CASE(drm_test_damage_iter_no_damage),
>  	KUNIT_CASE(drm_test_damage_iter_no_damage_fractional_src),
> @@ -625,6 +652,7 @@ static struct kunit_case drm_damage_helper_tests[] = {
>  	KUNIT_CASE(drm_test_damage_iter_damage_one_outside),
>  	KUNIT_CASE(drm_test_damage_iter_damage_src_moved),
>  	KUNIT_CASE(drm_test_damage_iter_damage_not_visible),
> +	KUNIT_CASE(drm_test_damage_iter_damage_ignore),
>  	{ }
>  };
>  
> -- 
> 2.54.0

-- 
Ville Syrjälä
Intel
