Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796765527;
	b=BuJw1fVVgX7VL5WOjKemXODRGU9B9sNXww75IcOa+/4qss5VY2v9WIOvNLNd3RB81In0
	 dqTEQcp3wswJyFU/q58ZfBWqXbSqrCFnI870CDq0PSQpID8HXkSUvvy80lcZ9/ZaTUyio
	 BL9IxEgrV4Kqpk64j3ymAoYmczb0EWc7FnaAA2knMNRgFNWaLVxyRFV4VaxnBmCQGhLsr
	 t2wwQhOdG7w7KuJDOpRCs7Em6/Zehjbb9BqYwtsEkFmIjvPpmNZvS+GkdZ6RjNGYQ5KUq
	 +fPd8zCr9i1ufRYuaJj5wT6U68d3kiZbDOX4MiJaoAr468zIqTomESb0fBRvOVpG+0w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796765527;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=+JeEZ8sOY1QDwZLVz0DAObKtFKYdXWOI83e5T7R4tQA=;
	b=mlYHPNsVCnUivbBxbMlTWSrp07wICvYE3CIHxXUf85p5GWA+ojnd+xorDjekUmBQWAEs
	 gOQhvIMWaQmO0QiK3nbkC8bRcJY//8gbdDaa+tF37M7yLOooHZmYw4OuT5hw4vpzxnpmL
	 5p7V3g3LdA3rkqw2/jB5Keic7odvhU7iDU3/s+qa12n/ReKrfIc8k5EifQJjMdwKlOt2J
	 Ta5VamHff51BYAY5kXDv36oFmcCj3MY4h5voUQL154J5i0AM9WBFGRlcQhyMcol7/sjq8
	 zDtFDYvwg/su+N2q9fkmKGylhHG8/cwwmtHF8owsuOmvSiSQrU7lu57AE0k3/98PHJQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=ikotaslabs.com;
	spf=pass smtp.mailfrom=ikotaslabs.com;
	dkim=pass header.d=ikotaslabs.com header.i=@ikotaslabs.com header.a=rsa-sha256 header.s=google header.b=G1Po0Ptw;
	arc=none smtp.remote-ip=74.125.82.46
Received: from mail-dl1-f46.google.com (mail-dl1-f46.google.com [74.125.82.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6D461606A681
	for <virtualization@lists.linux.dev>; Tue,  8 Dec 2026 21:32:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6D461606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=ikotaslabs.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ikotaslabs.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ikotaslabs.com header.i=@ikotaslabs.com header.a=rsa-sha256 header.s=google header.b=G1Po0Ptw
Received: by mail-dl1-f46.google.com with SMTP id a92af1059eb24-15ea896ddc8so350609c88.0
        for <virtualization@lists.linux.dev>; Tue, 08 Dec 2026 13:32:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ikotaslabs.com; s=google; t=1796765527; x=1797370327; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=+JeEZ8sOY1QDwZLVz0DAObKtFKYdXWOI83e5T7R4tQA=;
        b=G1Po0PtwGQum/e7G4HOI4rlqOfia3sV6f4rNklGVpEfki+yGXiLcYMeW1nhfOqrqW5
         UgWAi/enb0xznM7Moa7LGIxiIJDwXRq2Zy7XqmnpdcwQhWoCHmY2PRbt4b0V3RbDXJF8
         DhkK+lzbDAmcERXMVmwsYTGChTzcZ0xbxW56YAi1b4JVxGxctum62LMDw9VECd9cljz+
         PhGp98f58RCEjat13qzPu9uZ8lTtnCSgBXSwiMJ8Gcg5vdIj0MCGRZHkCXhD54zKdp26
         f4xRLh900rucgudjguMZ8vVTdOA3skKotclb+ZnU4MhqvQCyd2CsOV3HPhJMKyVR2EcR
         5qJg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796765527; x=1797370327;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+JeEZ8sOY1QDwZLVz0DAObKtFKYdXWOI83e5T7R4tQA=;
        b=nma5FE5oU5ai/ZbgcnNWewCQyWR5TmF1Lpc2hGkAlVlPND77x2EtQE/BuFr19Xw7lS
         RGHUdqe9/FaM7yAIRYukLpFqIezXaEVAzEURynog6MqEBTqXBAFgeRDEWL3a+NoTSQnX
         Jy52GZStvadw9SHuvNNhvaPLhW9jWizU32/8AvytR4saNPdnc44aWGPh9PcKvd+Wos3B
         i+wsKxE8Wq472gzVeHs3ZeOnrxO3TEleHmyQmwYYBsSIekDchL/xwT1P7nDp/HPgIRwl
         w62KhTdki95mqX7DjuNYcEh/SaIt/bj2BMUWm66LGvcezrDUPfUSEzbwA8nZVCg7u6z+
         3ENQ==
X-Forwarded-Encrypted: i=1; AL+hErGMhOooRfhZ7C+ejrdIHVkjTCZRy1R6e7VeF7NZSv3VnMbtnPLl3RyIBomdG4BtX6PEuiVJvsdw24Qn4SRptQ==@lists.linux.dev
X-Gm-Message-State: AB4q+uGfOcNiTONR1lgKOs0fNevpxovD6yk0ylAkHOkWVpsLn4Yfqi4Z
	ltOdq8IlmhzzWBLbDHyr5yhrBxjS8hu344rwK1HoDSJSgdP6t2Bsstirv3lHX93Qoqa4
X-Gm-Gg: AZFdTZeNfhPoQlqLVk5tQoBKd6whsugFKPOHmk8r4y1dgay7Zr6M/zlqK9i4ihd01aP
	WWvLgcquwMH5uyKtH2QZHWdePDa0MAk5Td+Bl9YV5waBNsjeMj4+5UCAu2MHIy05wbUMOeQicmk
	KbUBWOaX4O5NZDthFgXMv5NNg55x1bdXSI+kE0c7z6xidWPcS7VbulRn7AHpWLerovGMeYoTuSh
	uKISEvBEhiWE97GCyypRBKkeZ7IY05x2IN07kooE0rau14z9dyFFeznRMRA26x4JVc17E6mnRUo
	YqbTKvTn5+dwvAjRaCZgL32SAox/8nuC+kJxIW2h7tcpEyeRwVMsH3uaA7MaYwuYoR33PbaYNSE
	/AgQFyV29PiDaYqUl6E4uwLXRpg1fQfUDj2+AdzDKLqqU9id8Eh4z1iaRSVQZN2FVqZqwTgNOt4
	+R4ubhAyzo8pxIpvOssKlHxm66GRS0A/m0byHp82SU52pVpEH3h3LooFa0+wCPTZUVicBha+/ED
	IRIwCTNAX5qwHX9/VSMzsmcpN3X1oyLEpt0y2tplaMKJl9Wa9ivtKQNNbpdBwscfQmBSP3W6HFv
	iMkCNweA7kvyw27+Dqd2R7oflwTdZ2Bw7PjWuqlZ93C+CrmzME8RaWvtPZazEkkcXQjFbHU/9WG
	0qVNgbLNDH3JkRKIsSq9w28VRt3NxsZqCRa5L4bSJADVqPHKfPNAaISnLvolmJKACRZ6ihuUxC6
	bE43FCtfHuiBp4oNNiQw==
X-Received: by 2002:a05:7301:f09:b0:387:2d4d:596e with SMTP id 5a478bee46e88-389bc5ec45bmr610219eec.38.1796765526332;
        Tue, 08 Dec 2026 13:32:06 -0800 (PST)
Received: from gx81.tail3ecf1.ts.net ([240b:11:99c0:1c00:9e6b:ff:fe84:e26e])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389bef6af15sm630056eec.11.2026.12.08.13.32.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 13:32:05 -0800 (PST)
From: Ryosuke Iwahashi <ryosuke@ikotaslabs.com>
To: bobbyeshleman@meta.com
Cc: netdev-bot+sinfo@kernel.org,
	sgarzare@redhat.com,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	willemb@google.com,
	horms@kernel.org,
	virtualization@lists.linux.dev,
	netdev@vger.kernel.org,
	arseny.krasnov@kaspersky.com,
	yudai@ikotaslabs.com,
	satoki@ikotaslabs.com
Subject: Re: [PATCH net] vsock: avoid narrowing the receive queue length to int
Date: Wed,  9 Dec 2026 06:32:02 +0900
Message-ID: <vsock-followup.20261209034533.ryosuke@ikotaslabs.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <axct9QPCql78ef5C@devvm29614.prn0.facebook.com>
References: <CAN2NGG68dKx9L5sezmDhBNizJVAMGUPEnY0S78---NLRa-frUA@mail.gmail.com> <179640224249.3305.2809250812772533091@kernel.org> <CAN2NGG5MQMDDwCmQRxLEwOCpjKHRPv6rhhnWFo+v0+4u9kJcjg@mail.gmail.com> <axcF9lQeP3CMkhe6@devvm29614.prn0.facebook.com> <CAN2NGG5VFcWfZ784KkdH8RRmzumwBVLWxs1by_Hs2FUEwUPbew@mail.gmail.com> <axct9QPCql78ef5C@devvm29614.prn0.facebook.com>
X-Mailing-List: virtualization@lists.linux.dev
List-Id: <virtualization.lists.linux.dev>
List-Post: <mailto:virtualization@lists.linux.dev>
List-Help: <mailto:virtualization+help@lists.linux.dev>
List-Subscribe: <mailto:virtualization+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:virtualization+unsubscribe@lists.linux.dev>
List-Owner: <mailto:virtualization+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi Bobby,

> Maybe if the test can check that there is sufficient memory and skip if
> not?

Agreed. I've posted a two-patch follow-up series for review with the
SIOCINQ fix and a default-on vsock_test using local loopback (skipping
when memory headroom cannot be confirmed or loopback is unavailable):

https://lore.kernel.org/netdev/cover.1796693971.git.ryosuke@ikotaslabs.com/

Thanks,
Ryosuke
