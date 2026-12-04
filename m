Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796346220;
	b=zu+bPUQeGwf6a+JlhM9LKdP+aaLmbK8X1c0D+Tq36V0/oIr3f7+N6NIEMk5M+SheTbNj
	 xaJCvb4kJvZ7fy6b00m1Uxk8H8rI/2Ct9/5SF6dEsBh5ZYOQa2S5xviLUj7YG9GaK3+2q
	 gLTbFElmkUgRNY+O5ct1lkkwxWGwJA8JvSbOQnQIrZo84YCntcX9Mxt8FJYFbrxWoTILB
	 b9TEgRmi3Qqc2858QoTlXHVXpgz+qZ5eliYPZiwnY2Ul1aNj93j7RUsLpGK02W05CPENJ
	 9BoQo8DfCwU4MHZXRmQA1qEvvUJyDaBTtr6gGUeqOi4ncbM13/aT9OeC2vbpvBDkwhw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796346220;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 Content-Type:MIME-Version:Content-Transfer-Encoding;
	bh=Bl66oT9BrgaWwOfzu8XsIytj1kZnUNsWK4U6vcyApOY=;
	b=IA6XaPSgjIjWyjrzLGNT45EneoemmAI64DK0d9GTgdPo7nQPVwBSkJBm+fueV6mdKPZg
	 pWnrZ0HbKbxAlXGUVL09SNeBAsvHM5BoisGLsLsYp7MVo4D+AKfoqkyTsddWP+PLZg3Oh
	 n6d7P7Gnvo63OoOCFLKMEIyUeNCYpu1QJRBCil/9fTQm7VeFSO0DvLsH0lhTLd+L5RrOe
	 WPjP0AGKg/D/6P4LIHehJXSaT7IQFXWk8cbh6tSIu0ifYrvJilYXV3+qnMYzU5/RcH7Or
	 M5Cu3Xv+lzWizPGMKZ4S0atkdnY7ujQL3nQrWtaTtXNICG3TxPbHOZW2oh2VJJJXcpA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mdv5oYOG;
	arc=none smtp.remote-ip=209.85.214.169
Received: from mail-pl1-f169.google.com (mail-pl1-f169.google.com [209.85.214.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DEFE4606A337
	for <virtualization@lists.linux.dev>; Fri,  4 Dec 2026 01:03:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DEFE4606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mdv5oYOG
Received: by mail-pl1-f169.google.com with SMTP id d9443c01a7336-2f0481b35c9so3255625ad.0
        for <virtualization@lists.linux.dev>; Thu, 03 Dec 2026 17:03:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796346219; x=1796951019; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Bl66oT9BrgaWwOfzu8XsIytj1kZnUNsWK4U6vcyApOY=;
        b=mdv5oYOG71VBcEM2VkNjpl5dr1riMkfqE4hHokoXqTccalLJm6lyGnZfUhewj3+h0D
         VLPBMZoOMXTH2fpBuXQxII00q2TdCpfhlN/ThoW51MEyhVjLL6xtuMDwMINCWF2ge6Vi
         iAmbeYj/zyydHAVNyXLMlVGKZ33z6Tq4pJn+lhC+3KYbn7k0ukanAZlnBKyij9PCpRZ1
         /VWopSWFRWkp+8af8EaD8KmsYdejcn4irDZlar0C6Jq60Vmu1CWKx7b8jlncZbrvqkkO
         vXnpDHumLxNROan53XC4geOC+JhHjdzwKeXyjH8LwdjJrspYQMXFSxPODSBmYR/F5gMr
         wjVQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796346219; x=1796951019;
        h=content-transfer-encoding:mime-version:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Bl66oT9BrgaWwOfzu8XsIytj1kZnUNsWK4U6vcyApOY=;
        b=L806BHkBsAYM4CQUTKVcOre8+FuA9fvFttfsKDf+6rq6j8QBamgqWaBJn3fTE3y0wN
         Ejw1o3We7moYMkq90go6HD6To4S8WFGP9/b6/kKcmZJnVnv7fmL2PDFkulXsTshuG8LF
         QqW1H/Mu/qYY4kToMEJURfqrmZUfB9/5/pNT+xWbOLoMrkzht7BckHUOHJpqFd9nQOkV
         +tZ3hRkF510e5y8ArGBieEMQq2yNLU2PCQowD+Z0oRmzeEYhOl5Gyeq89GEfYhfGR37l
         k34rvh9QSnGKogHGeBlbojilLtN43LLEbLzIGVQmaQUueeT/Lo76vZfQFzeCacVl/jFD
         OvuA==
X-Forwarded-Encrypted: i=1; AL+hErG7HBjX5SDki0kcCS5d4sxqucdNJFL5GROKnkHKPBjfOlqAxDgj+J1sUmYr2mm1K0aHdyvDmvRpvTjcQ9gsow==@lists.linux.dev
X-Gm-Message-State: APuU4Z9nAZDTeiRJ03VuzlBXSx+b7rxvvflySLys+1BetU3QzvRcdqoH
	SwsSkb/bYyC5HWxb6cJxFFEWY8aVu8Enmf3/EqKL9ZeBMJUR62DHt6Ap
X-Gm-Gg: AZFdTZfigNJupVMlPR9kmBFguSyAD0BTUuePMdXYVbybKq5dx9rH5S/ez29Ly7nuWfR
	lb2lDRAnw18HwfLhht0sCl9mA5Js2U6AE0OUbklauP3YBS4IgNOty537gG8LBQ/SKCKJv9xctZJ
	WqUU4adc7H+5Wq/Tj5598sPQ8YuJCa4baaN/jm6oonBYHnHsNTamNmLtZwylUzrvnMouLEoILWK
	30RhwYbjoaM4MGrSyhXuVvcwqYq2FZ2AfsPQA26guNvh7z9A+uFQ7RUOV4f9HB0wss5DvcfPG8y
	0hEaOszF7h1YdknMSyaGAji9icRes4xLPWQn4GI2Okn7bY/IUPzPkoQWrYML1JLLhfwJVMTAOJ/
	P38ihbaDijBbyeXHyw1UMgglUm1Y005cIf5uluR741pZhxB9cR0UTD0HaADARVHQMcGhl8O4yfH
	3XNOYuS/wcL/GdB9qw4Dc0WO7cObVxZlRwXZXMRktyrQcvVIgQaveC5q+QjVnZ8RwDLevuRcgw+
	BIBtN3RryijBpmugBUv+EKvuTNDhv//7WzeDvWMIAXsRqK19zpQzD4XkT2alwOu3FytAbbMFuy1
	3Cl7MYknVpOTrJhfQOIYRDm+OFfh/QIJVY2tIw4PW/4KNV3twCL/hHDj/U4iCR8gBE5jnedA3X4
	dOM3sRGi97ANEVQYM9/zcnb+9FU0vu+sBBV7fCTN356ztJw==
X-Received: by 2002:a17:902:e80d:b0:2e9:7dda:bfc7 with SMTP id d9443c01a7336-2f1ba1a632amr2914535ad.66.1796346219101;
        Thu, 03 Dec 2026 17:03:39 -0800 (PST)
Received: from localhost.localdomain ([183.96.175.225])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f1b784d7b8sm2211305ad.10.2026.12.03.17.03.35
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 03 Dec 2026 17:03:38 -0800 (PST)
From: Joonho Lee <mynameisjune111@gmail.com>
To: Takashi Iwai <tiwai@suse.de>
Cc: linux-sound@vger.kernel.org,
	anton.yakovlev@opensynergy.com,
	mvaralar@redhat.com,
	tiwai@suse.com,
	perex@perex.cz,
	mst@redhat.com,
	virtualization@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	corbet@lwn.net,
	skhan@linuxfoundation.org,
	rdunlap@infradead.org,
	linux-doc@vger.kernel.org
Subject: Re: [PATCH v33 04/18] ALSA: pcm: notify drivers after linked prepare completes
Date: Fri,  4 Dec 2026 10:03:32 +0900
Message-ID: <179634617856.15491.368694265706846481@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <871p7zyjfb.wl-tiwai@suse.de>
References: <20261113-fix-virtio-snd-recovery-final-v33-0-13a934ad5ece@gmail.com> <20261113-fix-virtio-snd-recovery-final-v33-4-13a934ad5ece@gmail.com> <871p7zyjfb.wl-tiwai@suse.de>
Content-Type: text/plain; charset="utf-8"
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

Hi Takashi,

I tested virtio-snd without "prepare_complete" on QEMU. At first guess I
thought it needs a direct callback at that time, but I think that not
introducing the callback from your introduction is much more beneficial.

But in some cases, if both streams were already PREPARED when B's
re-prepare failed, userspace could still call START on the group. A
started on the device, B rejected START, and ALSA stopped A and returned
-EPIPE. Is this rollback implementation policy is acceptable? Love to
hear your thoughts.

Thanks,
Joonho
