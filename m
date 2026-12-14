Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.174
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797273316;
	b=xVXwKUretQoejdnXUXPkPj5s3dxk5tEk6ay9xuGEVisjdRCWjLf2k/KSVwweeZ2f1/ne
	 ZwTp9JlV26oigWBy37Gr2XEL8MeCV/BNXvMk0ZX3n51jcH0/b4CD1S8jhrrCoJdSAnc3o
	 Pye6yX/ouhKFmZV+bDv8fc8eJciaAY8a1mxakPKSAnQXF218uSwYperOYRttWkoKkSCLV
	 2HbDYoqbQTYOd5R2NAJ5rbiGLW/zRRt3z8xi9RpQIO9M4zynZOno0x2sM9Kw9TapBMFG8
	 uuuK7RvIWPXWKd7oG3Mm1CV5gvUB8FVAn7qHALfpd4JmDSumVY15UIHkCFGil62zdIg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797273316;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=GZJu7uK2oshbOriTMc+nEUNgKFRf5ftyzfGDEAX6hfc=;
	b=FoM6ij5nQ/2IZb6y6b8YftyBzUc83Ybapcpk7lntR9Lm1GKlezoZDK6gXg/+bwfIBpSN
	 FHycEuUjrg9GIQ6pzeIrXAXgkH0SODt9iIT8LtnPxDpORSFXWGlQ0A5qwsarP0OzAmnEX
	 VOzAa7Di+ZPkvxyJiKrup0CT5E19bOQ59yHeLcPoqK2CTo+8JS0qi29bUaUaTdWVWsX/U
	 dthhUQtF/o/3pn212Xl8ljqpoeR4Chbkz38rXiBvUh3lBqFIa1DNNEhCqlteYai2qODtf
	 BKQQDtmD2lGaLzKg7ER2FWSCcLyBOq7I5APr+3ryMkWSySHnbk60TZBEKrspqJQog6w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=RvwyuRnQ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.174
Received: from mail-qt1-f174.google.com (mail-qt1-f174.google.com [209.85.160.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E7F52606A326
	for <virtualization@lists.linux.dev>; Mon, 14 Dec 2026 18:35:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E7F52606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=RvwyuRnQ
Received: by mail-qt1-f174.google.com with SMTP id d75a77b69052e-55df91cf1e0so63541cf.0
        for <virtualization@lists.linux.dev>; Mon, 14 Dec 2026 10:35:15 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797273315; cv=none;
        d=google.com; s=arc-20260327;
        b=CckvfBNDsJNcDT43XL0biWBS7oQVzhmRxriNCBnjxZxE40MyOvlWfqgc9qE4kfZSLE
         hTmXFSQAkk127FP5bZyKVHFrXAJ/MKZbD6Tha0lbGrH6RtUxNDczS6+RBzUqY6ITiKJF
         KnA99bP2B9jGdwF6KuwOhvBi6oPHzSEIVC/lJ7smKR22MAjLMRQB9twFrs9H7gVoseJn
         rA9uV64Hq1DkEVcqhl4owWFmyKR/+7NRHUUcQzdRCv6csYEecw4n73zerHdWzfyEwGTG
         Mt2ADf+omiKqozb0qiC0bpTHI9iHFn82ZY0GoHqNqUpV4wBjWNMtbJyem1fBR5igKJqJ
         fEZg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=GZJu7uK2oshbOriTMc+nEUNgKFRf5ftyzfGDEAX6hfc=;
        fh=Q1ZfXYn8A/unUbfZVR8sYj2InKEi5SHapX5kwyCH9w4=;
        b=JkhsPql4ooLEpB4RNHEP7Pp+BQfEYzO4rVSsczPVdznEjq4R+m6jmnh2i8sIqd1gOK
         zwenev/3/glRv+u4qXLbcxE5T2NJKZZsvX5LhyCOAmHcxiW92fQw2tro1n7H7LEB9/2N
         BGzbj4gg3sHOH45Xc4mFbanXGqAxZNutVJA0rYA7wouu9L1iS1sIXoyOFm/+OvCu7LSN
         7/m2DcAqnnPJF/pbB63x+aIqAh2wpcuPwSiQ7KCNj6fEHGrpUheFU8vs+MgDXUInqi2v
         +LStrNPS6ft5gpwSpR5MPen0Rgo/zVwJYBgSd+uvfGi/s8A8C1CYtC/JXSaoq5clSmmK
         Iw7Q==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797273315; x=1797878115; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=GZJu7uK2oshbOriTMc+nEUNgKFRf5ftyzfGDEAX6hfc=;
        b=RvwyuRnQf+a2cqGO0g+5LOqsBP2kMIpEw5R8QdQciswJhtjKZ/S6mNkuN4Eqgd1DO4
         N8yqlNuTVBFpA8lAyENPM6DKAjILorBgGjpkoQuVOoaVEgEiYdC+G/NpuK9nZmhLuytY
         ji8vNWkkp3IpQDFK6pPDh82DvKFQab1JUqLpQLS/8Y2buyaAR2lBfyvQDLoBaCZ7EDkN
         1YVIhpyPRXZjgjRZ5ppA3fHc+SewoHI6s2Af2455/NNvF/i72Be++JgOWMEMulEPOz6I
         0OF8qzgq+Z3JaOn0T1JsSLtd2P+E407uweD5wCtjxu9ofJDqVbEh6Adj/jH+qGKNnqux
         8zYw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797273315; x=1797878115;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=GZJu7uK2oshbOriTMc+nEUNgKFRf5ftyzfGDEAX6hfc=;
        b=oyW/G6+pt+9XxlBDA4UqP5MmynkPUI5Lyd8k9ExTKBpUt/kwVoGLujV+U3deXlyS3G
         36LAzWcRSVaII9x8Hu3gncBWt6/Eu7dbNjBgOVfT98P1g1llbJa9C1xGGOSlHgK6xIeI
         OpuE4HIyRfXkF5l0i2YDdySEaZ66sA79xqXQ/5uioD0tbva1vg7RqVqdLOXbBZC718gB
         /Ex3byfm71bFgOYnbonvel3MlSR3kjj+h0D/QENkazOB+0PdAnltt6tuo84AzJKd35H0
         UrecelsrYVxJ0isTBGLRC3ZI+ZNl2xaxEB3SrjI2onRaAPTD/ErTGF69fsdXoNvAr55i
         KRqg==
X-Forwarded-Encrypted: i=1; AL+hErG+yf4QIX227QGlxBam9i0EIxX38Th6z8cM5nZ6tX9zcyjfekyU7qxO8wJj1/KTH2xcVgi0wx8Uy7YmRx2njA==@lists.linux.dev
X-Gm-Message-State: APuU4Z+46gLmMJVrPIQfqp5ZWnWnIyRVrlrrLWUP+A6NuQcSbbP4Yt2/
	VuDbFLlDIIbLP3WPjvw08c3BAu4QP3wiQ/kGkVPIhMa6s/OMmioY3YdKiIJ437wAz8ITqIDlEnf
	T3qzswu9XCTssNH7JPQqkzch5SCZqzgacDi+gYKTC
X-Gm-Gg: AZFdTZfYeTVIABhPdwJ/9GEiV60lmvuS6Ky+1/LX5x/drJA+WfWZm/xO4PdUT0pUUWL
	gbtcJCZenIVgADiwPldEC2Q+Z9JtyuezUnQvQQJLMr7UxJhJUzZxhf+JDiN1nMwDIohO8s/LSHW
	5mlb/wiARTvQaaPrN0WNJ+53Zh38mpXWqt+5491Vx37Us32OybgtZXOfUCPurRodDJ86UKWwMby
	/LlBNxvj46RAMa4h4G+ECeg930VHcNE1s6ub4J8yMIUsAtjgXWIlgVSBJUU//BYOPcMqeBybWTL
	gJJ1dd375wEnTRCBIc8AyKcH6z6DHsLG3NjJSAyzB3bFpMKIOc0hBufagayzngR/oyElwj3Es9w
	FkLNZTlQ0fEa8rYmDT4sgHDPUcj+e1goXrmNBpocYE7M/68YyFYIdYrazXGYtBrNVIISV90s2wn
	jmmkOcGX9rxpFvI7pSqIOri58NRWXqu8iI0sqUDEvazIj0tiE=
X-Received: by 2002:ac8:5c94:0:b0:55e:36fd:9305 with SMTP id
 d75a77b69052e-5602f3d369emr252671cf.26.1797273314162; Mon, 14 Dec 2026
 10:35:14 -0800 (PST)
X-Mailing-List: virtualization@lists.linux.dev
List-Id: <virtualization.lists.linux.dev>
List-Post: <mailto:virtualization@lists.linux.dev>
List-Help: <mailto:virtualization+help@lists.linux.dev>
List-Subscribe: <mailto:virtualization+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:virtualization+unsubscribe@lists.linux.dev>
List-Owner: <mailto:virtualization+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261214030448.2826328-1-souravpanda@google.com> <20261214030448.2826328-6-souravpanda@google.com>
In-Reply-To: <20261214030448.2826328-6-souravpanda@google.com>
From: Sourav Panda <souravpanda@google.com>
Date: Mon, 14 Dec 2026 10:35:02 -0800
X-Gm-Features: Aa3M54qyHQvuSjQBMeDvZzZDLuzjd6ZJ38l7hSxTrekGQe9c91rvkW2wCGRWEh8
Message-ID: <CANruzcS6y71eY6T9KMXNCe0yEdMzprt+bEb5PxEjoPrD6q43Rg@mail.gmail.com>
Subject: Re: [PATCH 5/7] vfs: allow fallocate() on character devices
To: djbw@kernel.org, vishal.l.verma@intel.com, dave.jiang@intel.com, 
	alison.schofield@intel.com, pankaj.gupta.linux@gmail.com, mst@redhat.com, 
	jasowangio@gmail.com, eperezma@redhat.com, viro@zeniv.linux.org.uk, 
	brauner@kernel.org
Cc: iweiny@kernel.org, jack@suse.cz, xuanzhuo@linux.alibaba.com, 
	shuah@kernel.org, david@kernel.org, nvdimm@lists.linux.dev, 
	linux-cxl@vger.kernel.org, virtualization@lists.linux.dev, 
	linux-fsdevel@vger.kernel.org, linux-api@vger.kernel.org, 
	linux-kselftest@vger.kernel.org, linux-mm@kvack.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sun, Dec 13, 2026 at 7:04=E2=80=AFPM Sourav Panda <souravpanda@google.co=
m> wrote:
>
> vfs_fallocate() returns -ENODEV for anything that is not a regular file
> or a block device, before it looks at f_op->fallocate.  Let character
> devices through as well, so that a driver can implement ->fallocate().
>
> No character device in the tree implements ->fallocate() today.  For
> those the only change is the error.  Instead of -ENODEV they now get
> what the checks further down return, which for an otherwise valid
> request is -EOPNOTSUPP from the f_op->fallocate test, as for a regular
> file on a filesystem without ->fallocate().
>
> The first user is device-dax, in a later patch, where punching a hole
> releases device memory.  An ioctl could do that too, but
> madvise(MADV_REMOVE) is implemented by calling vfs_fallocate() with
> FALLOC_FL_PUNCH_HOLE | FALLOC_FL_KEEP_SIZE on the mapped file.  Going
> through ->fallocate() lets an allocator release part of a device-dax
> mapping with the madvise() call it already uses for shmem.
>
> The permission and sanity checks in vfs_fallocate() are unchanged and
> still run before the driver is called.
>
> Signed-off-by: Sourav Panda <souravpanda@google.com>
> ---
>  fs/open.c | 3 ++-
>  1 file changed, 2 insertions(+), 1 deletion(-)
>
> diff --git a/fs/open.c b/fs/open.c
> index bb484b07390ac..95ae2d2c1f075 100644
> --- a/fs/open.c
> +++ b/fs/open.c
> @@ -321,7 +321,8 @@ int vfs_fallocate(struct file *file, int mode, loff_t=
 offset, loff_t len)
>         if (S_ISDIR(inode->i_mode))
>                 return -EISDIR;
>
> -       if (!S_ISREG(inode->i_mode) && !S_ISBLK(inode->i_mode))
> +       if (!S_ISREG(inode->i_mode) && !S_ISBLK(inode->i_mode) &&
> +           !S_ISCHR(inode->i_mode))
>                 return -ENODEV;
>
>         /* Check for wraparound */
> --
> 2.98.0.rc1.278.g4ba0cf19fe-goog
>

Got feedback from Christian Brauner <brauner@kernel.org> to revert to
the RFC implementation wherein we do

+ if (!S_ISREG(inode->i_mode) && !S_ISBLK(inode->i_mode) &&
+    !(S_ISCHR(inode->i_mode) && file->f_op->fallocate))

https://lore.kernel.org/linux-mm/20261214-punkrock-befruchten-wahlgang-bd0d=
71b822a2@brauner/
