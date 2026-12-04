Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796346406;
	b=YFQK6lqNzIROB1QK8YV7W3/AFGYhoT5xKex9ibm0VkLamdgs/bigAObl8/nvr10pX5B7
	 jwNqnnJgZTOQor8TfIscHWv3I+4wtaykK8RBXUHPY5qBGAg/LN67cLs/4iSUQr/VW1mOF
	 ZD8gO1Fg4SMn01xaVlzKT40nXu54jhkVdT3m5oUgZEINJd7yH/XSQdR0naemLHNedU5+l
	 gp5rbE8gu8AeOcNjOIYVvJWNXvSN2tF9Y/9+G1pIRIexPgnwGpO5J1ie8RVxCAj7PiPGg
	 U6Z4Nl8LD6+KlxRo4VxMIpEuQ5f8yLnpCjPgcOR2MVYRXiJsncI8m76/eVPq6U++MzQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796346406;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 Content-Type:MIME-Version:Content-Transfer-Encoding;
	bh=d9rE1Tg9o8HVJuhxbQiu6JAQUz7k9Z/0gJEcQoPZ6zg=;
	b=PGmSRLpxXrcIRAbEsZiHjoiwTtuwNIXzoTN9GUkfhgZ/0qrS0wNTMONAzESiIdgDpAd0
	 coVUN9OVUM8f/403rDtM7MFeIBOnWHl/LLBF6ci9iKlnLR5V/Z9KbmlRC7k6CXk77eBlK
	 PeafG+D33/qMmhCcn84vs7R8uepzH2QKLbFiB//Ou5kaUFnvHLy8vZxXyVLqcSHJrVazu
	 RnVjFXerbnlyEsVJZlaFhJXhAjbgzfDMvrxxUqJxVFE9SkX064DXQ3JXiDL67Bs8WEHOp
	 vlttwXJgYhEOe2ZiYClO3XvP11qtbj1xHTCEuqDfGOoZ6eU8zUd0O18KpW35ZTjX1Hw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yL3kdEHI;
	arc=none smtp.remote-ip=209.85.216.52
Received: from mail-pj1-f52.google.com (mail-pj1-f52.google.com [209.85.216.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 71FB1606A32F
	for <virtualization@lists.linux.dev>; Fri,  4 Dec 2026 01:06:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 71FB1606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yL3kdEHI
Received: by mail-pj1-f52.google.com with SMTP id 98e67ed59e1d1-3b51a9606e8so132572a91.3
        for <virtualization@lists.linux.dev>; Thu, 03 Dec 2026 17:06:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796346406; x=1796951206; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=d9rE1Tg9o8HVJuhxbQiu6JAQUz7k9Z/0gJEcQoPZ6zg=;
        b=yL3kdEHIc8CXcHqJ8YDypvLczOwr8R5cDAS9kALOKtAnImsW/RySQ8ogYVhPqT2Zwu
         vXhwAIee9Y1eK8/vyijWAPcB+T4CSNZSib55oCpT0J3ZANbJ10haAjA3IRyHbIuyZ0q/
         BPN4PBGh6pV/D9tlMeThfCucAm+iSRHFb0CnHeHXnuQP4i0sqsWbOVTvyx8/OP0bXWue
         RgzK5Q2vuc2aBGYMjnBtaP410pOe/WtdCD7qZqUauNpy4FSmpyaocFy0m0X0mC8yoB0y
         lu1s7v8gAP0dqKryFn+r9jMgdjwnsBRi9Pz/nMvR2/N9BixMQh3NQ+wCvcQnx2QgZ54K
         2xxA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796346406; x=1796951206;
        h=content-transfer-encoding:mime-version:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=d9rE1Tg9o8HVJuhxbQiu6JAQUz7k9Z/0gJEcQoPZ6zg=;
        b=rJyrnVhXKhCG7kH/imboNR1T/EJ4jAqOCdvbLBHgsgYXOjohd8XKL9/VxpT7MOoJSy
         97Z3Qg3XsEiCgcTdaEKoUNuofnM99LjR9eTFN3trp5gFa36PGIXyiO0nGURUYXDSlROY
         nUcIci/G6e0cHRNDASKqRIa0AgnC5gOGWPiDBbTjILA5DUfSci5oReP17ey5ipw1ydif
         lrO1TK789MPzX+upeAbfcdzytccW61L2vO788AojJZZq3bI50nfaNDIVExdwv88jT7nO
         uiPRDybF+SoGf/0w8rWVMGE7wxbd0DvENoz58q92PPbtGV0wYaUARt9y7UNdfo9u1FoO
         /wXg==
X-Forwarded-Encrypted: i=1; AL+hErGChga4MpyOO7KaJy/pLppZqtSm8nmmofzbBhzpMFaq6nGupB7zWgg0CNl/wStXD7xUrM8/0bpOBH0f+57LnQ==@lists.linux.dev
X-Gm-Message-State: APuU4Z9szIVSnVvGqN2tT2Y8O2tNKp35f5A3XcPJgHnaQ0kEO69G5hZE
	Ohtz2A77qn1PLO7MgWGFGFkGooKjCK0RCKeZnTOz/8DJ0cO1W6LpAMPS
X-Gm-Gg: AZFdTZdYAVg660/KRMpOEN3GEEMNi+29XcgwOEYriDQOo9O+ptLqrTap+PxyR/octmU
	qXDZIbBoogx9vDF+cccTBZ0WQ6pKMMVHsTclgkW4uJiZjX9T+MI+pDWMDmXsr2C0DL/Uc20rr2p
	apWZDvT6KnFryVnsm37sT9bPpCB8ytK18TgP2QnP6oxNcI+GjN8pvlvHcL3rxwyXNqLyuEZABUW
	XkP9cNhVutqhrzfGk4fDl6xucVh1uBUWemywWtK11BKEAFC9RDleLmssdQbUaRPqCx2DP77V2LX
	6SGv9C189c5XVk2EhrBagYlQr5Z75Fcf/opLFrKwXxDJDKu+04ZaaSLfM91I2R8XQvG1VfPcpGd
	52MxBMXVFfJYmkNxenvG2Um/yN60s6xJn0h4jYmda4mbKcbQE2O88gwl6JAK1tMDRb/u2z0O49D
	GQirvlWMrng1bwV92RhrnHwFwsH1vxfKisovcHgAqH6em2Sc/lkgn9Zib632EkTCJr2UurngYpF
	neB22qG8nKS2tfydlCGjzeKNE0LIikxdVftt3zx4R/0V5BZCeuRvCGmef8OHzQ64/PVXKNdUtW9
	E3Fc82tOr3J3l4RjqsmkySGMHJQNdSJBxVFF60HNUbhWNMgzbp+L6RLLvZal+nq6RTueR/sLxvR
	14Jj0eiuqREveHvtyJEn4SPHSVeVx57NyeA5UguTkw83g3g==
X-Received: by 2002:a17:90b:4d10:b0:3b3:b417:607d with SMTP id 98e67ed59e1d1-3b5e0649161mr295296a91.18.1796346405637;
        Thu, 03 Dec 2026 17:06:45 -0800 (PST)
Received: from localhost.localdomain ([183.96.175.225])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8de120fef80sm428128b3a.13.2026.12.03.17.06.41
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 03 Dec 2026 17:06:45 -0800 (PST)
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
Subject: Re: [PATCH v33 05/18] ALSA: pcm: serialize linked buffer actions
Date: Fri,  4 Dec 2026 10:06:39 +0900
Message-ID: <179634617928.15491.11328437719356026660@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <87zeunx4t9.wl-tiwai@suse.de>
References: <20261113-fix-virtio-snd-recovery-final-v33-0-13a934ad5ece@gmail.com> <20261113-fix-virtio-snd-recovery-final-v33-5-13a934ad5ece@gmail.com> <87zeunx4t9.wl-tiwai@suse.de>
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

I checked this on for-next branch, so I'll drop patch 5 from the next
series.

Thanks,
Joonho
