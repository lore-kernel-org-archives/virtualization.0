Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.54
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796237799;
	b=l17ReWs57RZJXADWl1e4Dd5a9Qck1t4JGXshStV+Z7JvKEJomjEUHOZGXPGVFae6Yc/Q
	 p4+brfqlVhhLAVyoM0aJ6TKjIIT4JRtr2ApP7n9NoRPJ13V8AKuDBsk15HaB35lMbTrSu
	 t5LuNseXTV/YzxNvDocmUxvOFy8cu+JV35+qAzeYjglw3oz1qLB0/+N6fLdzlgQkowdjs
	 B7fBIewu22iEpgI77XtLPEs2vXqtjEvdgtwGH/7n71MTQQmo/XzcwpmUetrtYzIce/L+H
	 wK1uWgxtuTSGxqqRa7bRfynEdFU397lcw0hBLz99c7Tl3j6GHgzFWK2xDZuO1WzOFog==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796237799;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=x1mSlSaWUT03M+cZlRtQADI36XDU3F0vBPsdS8oY+aU=;
	b=Gt4SZ/ayqrXPF1V6NSFlap3HqKmrYF0wcFRsfCSe0NLl0qlh2GROHFwZk0Eh9WHBiMk6
	 K+Az0Gyx12tf/KgYCLUCRuvCr6viSY1DlV+Uq5CbqYOAgnhM8+FN1vT9Dluk2RT+Jw5yU
	 H0YQ8fKSN53ulbrIcLpWpBS6aR8WAQwP2pZp3kQ5mkbfVz+ulRnwHsOD6u97F+ReX6BIy
	 whCG5iMSPlFIme9D8Lc+VSi20gQ6zChBmZd4eHd98pj45nI1XvG7OapimESJW5VQe8UbJ
	 1RiySCOswqEERqYx6sP7NswSUrw7w+1JyFlp2zsiOS2ubLo06KdfTlzg8+CpGRxntcQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0qJ7zFsL;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.54
Received: from mail-yx1-f54.google.com (mail-yx1-f54.google.com [74.125.224.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 310EF606A335
	for <virtualization@lists.linux.dev>; Wed,  2 Dec 2026 18:56:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 310EF606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0qJ7zFsL
Received: by mail-yx1-f54.google.com with SMTP id 956f58d0204a3-67c6a0abc2eso14423328d50.0
        for <virtualization@lists.linux.dev>; Wed, 02 Dec 2026 10:56:39 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796237798; cv=none;
        d=google.com; s=arc-20260327;
        b=tCJKFJCvbARW4cDJ+elQqMzfOrdtj0kHhPRwChz7iCg6v3A4/9HttdJxLxzF0/4Xti
         aMoymug8uAfy0dbjtl+bNa/FlAIPaK4EChAgGiUtq41q+/XMw6XZcoN5U3ea0cLtpG34
         deobfqgmCWMQcFN4XAvIWUbx+QewfRXRA8OQG7hMR8wpHAnvVn3e6mXd8PSikSJXu3To
         9gbdT278SlaoBH4/R4HOYv+ewfZPSHpvgfqW3+93aE1vrz+U5ZNLq5l62ws29uhUfIF3
         u1LF/0HPTJbEBmWMMk6D88ge508Y2zjuOwzSFJjggxYJw1FYryDxKWtlEOYKTAeK6m7W
         a3KQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=x1mSlSaWUT03M+cZlRtQADI36XDU3F0vBPsdS8oY+aU=;
        fh=dYC2+j9Kyna9VkdQAryWZXc3072BoMRKvV61EA4Ok/E=;
        b=F9G45eKasxFrUUpkdqcfA/bCOQ51Db//G86vQ0mkkjKHswfWi2j8TFdfBVcRvYokOp
         IJTdd1keqsRqrqXLvLAqGZHDeOj6dF0j0V8aa2Isstc8/N7DqDbrgcREuIXrkn1jVBAd
         Vu8lZ/rUaUmfGkSsh+3IrdgnNm9fFjAguLMGg4a4Bp073Lw4yH0itGv+DQ/ymLljbXUJ
         ExYrZFXmzxVEoaZCY39okj51lb+zzZdpLWiA/IwM0Ns5+0TSbWKYMY8jaBhMFrI+exU6
         PZ1MfCTEXB9wAubldX4S9qyc1XLuqtzPiPpEmMJsUBcFhp3mgutUbzK3jk2DxfLYhZw2
         YKdA==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796237798; x=1796842598; darn=lists.linux.dev;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=x1mSlSaWUT03M+cZlRtQADI36XDU3F0vBPsdS8oY+aU=;
        b=0qJ7zFsLw4jrj0jZ15qc/IzXEyM85+mdC2jsMjGzWWE4v6ttp4cs4pI5ePo+J+/ieb
         GsRlc6O8IYmc/0aXkWU8XWEhkI7rWAho05C/0Ai+haaty2qD2/aORMSDrqPjVWRTczd+
         W9BpOsl8RA/AW/GGCiEvx3UcHApULjsBrPwDcZ5regllhc39zbG2qT44j+kpMweEl3xF
         KRHzlSGy+XGaKd/gRZNbFBoHw4QTpTYRUjBPPbZz+LSLu3PUt2R+aNV+v0LmCpm62n1V
         pmz7POfM4Wu0wuXMxykiPiHSQsvh5HzzkM1n2Nm3hIwvFMiJePKPotG7hZKRbvF538jS
         zj8w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796237798; x=1796842598;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=x1mSlSaWUT03M+cZlRtQADI36XDU3F0vBPsdS8oY+aU=;
        b=buNiIYWuVAfzR49yyoOdkMTIm0P2OAHdM2NFALyXUbKTyd9wKAZ1diqNxUqD9k9aUK
         xnzeoJdOu+P/pgOVwBxXHkH8jb865wC3oDXSzMqEDewxWTy+8AnWCFTWT2VMmBVWqeIT
         TXEXGvGFx6dKlPWiaAKe5JF7FZ1VpYbxN8HjD8lfmTWDtUaT+B0qrbXJtctNjk84UZCI
         aBBpTPwV89YYvbiiEjwfRctOIVEh9Dq9mtovnIrTeBmxP9LNUorFN+BXdJ3pnrt7jJ3W
         USSD+CMnq9TTJ1t4P3TWNL86KpzuLkhwOMgKS4jEoqyLTo1Rg3DLoetXDAf8d2FUAXfC
         3ITQ==
X-Forwarded-Encrypted: i=1; AL+hErGQPKid1bB9IeM/DhEgcJoOvQTdEpKrYjZ1zEeGf9dgx2h431cCz8mH5n2baxd8ziHDgpH/CX+Au3eGjUnlOQ==@lists.linux.dev
X-Gm-Message-State: APuU4Z+d4YJmIbBvul8UPv0IxthshLHZnSTijQv3psEQNz9Mjb6Y7b/Q
	yb81+A5N95TTY8LWyUngfCmwBeOfABKsUkUd2Eu0o42dO8QWFbfTzo1lGOZn1b5zGvCOOU5cLlQ
	cAvuCSwUD6DxGSm9Riq9SPb3Z7G0pQuY=
X-Gm-Gg: AZFdTZc6XT6nF+17sHYHNoruP2FbHqUcfxLuZ/Xd5FBOKsjemmS3B5WE5jh4VBi/oaJ
	HznEgyy/x9Lvz5xHiXvDwjqQboCcpu+oHFxlr/pJkqP54ltHpSIBBfZhvB0qyBdZ1TriIX1qOGf
	Hbhpt3jJjeH9xXzG4uuf6qNv72tUFcA/yEg5nSES270NFv3Soikv/+dpU+Tr0ROgVQ7xzbTaitA
	xLfS+jFQe/jHZNhUSs2g6R0SQT6qV+3qAzM7D8uSrZl2QQqW0wyzlhlmaBUT91Kp2OL2gHLM/yy
	++R3PLtXdvu6FBM6V0rmCSlmdQEn3Y91bwwgGLYnzBI1P2V1sKaMTAkAOMnBrkbWqkiP6lmyvLP
	Iq4jU1Q/P0fOpjKPbCoLgpMKGHG7T/heO9WdVkpf1URV3z6IcPRyPb5ZD4QRH1+1b+O/r+w==
X-Received: by 2002:a05:690e:4011:b0:67d:ab26:f8d6 with SMTP id
 956f58d0204a3-67eca0d97d9mr365428d50.57.1796237797999; Wed, 02 Dec 2026
 10:56:37 -0800 (PST)
X-Mailing-List: virtualization@lists.linux.dev
List-Id: <virtualization.lists.linux.dev>
List-Post: <mailto:virtualization@lists.linux.dev>
List-Help: <mailto:virtualization+help@lists.linux.dev>
List-Subscribe: <mailto:virtualization+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:virtualization+unsubscribe@lists.linux.dev>
List-Owner: <mailto:virtualization+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261130124434.474178-1-ericcurtin17@gmail.com> <87cxrjwttc.wl-tiwai@suse.de>
In-Reply-To: <87cxrjwttc.wl-tiwai@suse.de>
From: Eric Curtin <ericcurtin17@gmail.com>
Date: Wed, 2 Dec 2026 18:56:26 +0000
X-Gm-Features: Aa3M54rBMbfGlytbRFgnHoDPiNg2TTM3Lbz7Vu12_-a0JIT3WchGd4JgVlW8GSk
Message-ID: <CANpvso5nZcZdG5a9j6ZLMPinZ1YnwB5k1Zz-+=83sPGSL_0ZVw@mail.gmail.com>
Subject: Re: [PATCH] ALSA: virtio: report device xruns from the pointer callbacks
To: Takashi Iwai <tiwai@suse.de>
Cc: Anton Yakovlev <anton.yakovlev@opensynergy.com>, "Michael S. Tsirkin" <mst@redhat.com>, 
	Jaroslav Kysela <perex@perex.cz>, virtualization@lists.linux.dev, 
	linux-sound@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

No problem, this patch "ALSA: virtio: report an xrun when a whole
buffer passed unseen" is probably the more important one. That bug was
actually encountered. This was just a follow on from the sashiko-bot
review.

Is mise le meas/Regards,

Eric Curtin


On Wed, 2 Dec 2026 at 17:29, Takashi Iwai <tiwai@suse.de> wrote:
>
> On Mon, 30 Nov 2026 13:44:33 +0100,
> Eric Curtin wrote:
> >
> > The pointer callbacks stopped checking xfer_xrun when the ack callback
> > was introduced, so an xrun event from the device was never reported.
> > Return SNDRV_PCM_POS_XRUN when it is set.
> >
> > Fixes: fe981e67568c ("ALSA: virtio: use ack callback")
> > Signed-off-by: Eric Curtin <ericcurtin17@gmail.com>
>
> Applied to for-next branch.  Thanks.
>
>
> Takashi
