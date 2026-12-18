Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797628343;
	b=UO4EUFB/o92uRqsGdvBuUkpkuai6f1LHn4HlcLECGVMMTSPKTuL1sWmRaUbz2UkMOE+g
	 Ph/I8asvShLvfu7UTyVWDI3quG6ES0Sk077GrEuReJ6YJqcHW9R6fqymzjT12tkD9gcFH
	 kkjFdq/mlLaRn0w06St0qfShQzib2cUTOpALzWemAfkCQ9gTIhgRwsDZQyHRhzB70IsdB
	 WcFeivqNjZeE8djjjcjCDm1YGFm2LxXDpba4vYDCbhqmKqIH3Ljy84gLCTAL3NQEIr7fd
	 c1QIEvHDhD8jgxOQ15X6qiZ3DxyKi6mj0T9K+4YedV9cFniMSlx70gu8iFRCb9Z1idA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797628343;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:X-Forwarded-Encrypted:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=rgQxglEw4ZCRDHCZOQxSwSblOnUQw+orOZRZl837YJ4=;
	b=tlcmYIgtw/E58WtE7x6uewEyowMPfIx+G7uKqmo2NnBFf6uiN1NRoBjFEWBE9rp9y0MR
	 ZX3PKOZYg6dBffI+otPekVTMOwAlXqHWMCSBeHe0/gGyT/ZEPiEPd+f5SzIJskV+a0buZ
	 vDzThP6aggYiYOApdSOWOclh2Xw24YAmKJ8wg3RfmMUukTrCxOSXf8Hh6zaT9gxz0zpp5
	 cHACr4Y5lyNK7kzaz34BZY0cDTBpbJJ6+ArhpucbajfFs2oaZTIoObt2tXFgEtjINOF+3
	 sbtm2Lc/W/39ianHvgrdrNtPBkPaBl1NqSsa1XuPcV983LLaLgIruw6uRf4SGvZIQaw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=linux-foundation.org;
	spf=pass smtp.mailfrom=linuxfoundation.org;
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=google header.b=XKDyo6b0;
	arc=none smtp.remote-ip=209.85.218.52
Received: from mail-ej1-f52.google.com (mail-ej1-f52.google.com [209.85.218.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E7E7F606A33B
	for <virtualization@lists.linux.dev>; Fri, 18 Dec 2026 21:12:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E7E7F606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=linux-foundation.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linuxfoundation.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=google header.b=XKDyo6b0
Received: by mail-ej1-f52.google.com with SMTP id a640c23a62f3a-c55e81a5ecbso422478366b.3
        for <virtualization@lists.linux.dev>; Fri, 18 Dec 2026 13:12:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linux-foundation.org; s=google; t=1797628341; x=1798233141; darn=lists.linux.dev;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rgQxglEw4ZCRDHCZOQxSwSblOnUQw+orOZRZl837YJ4=;
        b=XKDyo6b0vGyUth6XbbGSZaNrLdhSWjCTCOmlkGTcdvMs17jJbSBdp33uqNG8sagbBE
         efxS/ys83EyI1GsZ3H7kKqjj/IZytwJzxsTNiNafwgk2RxIV72uXVHAcBmHoNgC9k968
         4na2xFPUQfHeYzaz3Tj5xSmjjQRKqYxFjHju4=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797628341; x=1798233141;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=rgQxglEw4ZCRDHCZOQxSwSblOnUQw+orOZRZl837YJ4=;
        b=NsuuZ+wnuDimsIh89Xo/+ra26PEaIeIpK4zNuuzdPXqxFm41ucD9XhCiqtvrZ+1Ba3
         2pJzqp7PwmRmhunqmcoAdONkiZcALaHbNq5CnThb/OuI7lXyBjL/9izX4f2OFJkBF68G
         c9OJPN1vSMYQKxaeMSRD3rqi1vySL9pBxHB3FQRgHAQ22R0naCP/cWj6przv++Q7rKQQ
         JMOqQrmLlkNn3l2+DTTf6i+lMKWSXaBILe86aqXgjXCfWxi6QwDxAJUPb/eHNTezuBEx
         p5UH0kU8cOZb4+85YNcNkEA3wu9+g7gh3yODWWH9BWlA19LZXt3dbFaaxLmic3LcM2ph
         3yjg==
X-Forwarded-Encrypted: i=1; AL+hErGrHbiylQG6e5fYRHATP2Y3VVixrIA/wS5xGAd/yMBQ4X8B4vXDHe5tmYAr19y6X52xbUAS04Yeobm404DW/w==@lists.linux.dev
X-Gm-Message-State: AB4q+uHKet3fuAH/OWWFKjgb8Caaf00nybk1u9nt912CWzW1MsaIyVfj
	lUcYSwvuK7aEuBz0ibAcwIhGDRtGQZdQtNl5dW5DJRXuMxmD+QCG43gSQN2gSXSqXSYOE1nYck2
	aagdYyZo=
X-Gm-Gg: AZFdTZcDnaS7ojLvhHZEuYd1pgunZcWIE3IVcDNUXZj0LJ7QB1dFmWVqup2PJ7lFTkH
	bgcFpd1kQDFcs6zjfajSnuRhiTN8ImiiNcWCUsZF811oOtZ9k6kF9EDAku05LmR835F/Bw64/iD
	l/40QBBYmFWPmqyTib7ySqQUJw845+9rPQqv/TvgUIyzFGy9ZlhMlB/Wic89UBE/OCU1toLD+OH
	svjE06VoHL3um293EaUMUHuKA/BTrSdZGNTUa9n/Zl3vUQHTqZ3iB2WMj/3MpNQMFtD1NpngqoF
	h7XNTtoW+beH21CcvOxpuHrQpZNt1/vfhTECCxo4zeEb6h6KmFvjfX+JdxUzbHnkte2/YCQksI+
	VU9Z2x1vgNDdMwGBKP5vieBCZ+2QKHWmnRK0ihqIBNh/DxafGsBNDRodxiT9iQ7LrqWdQ5JUHTF
	jAZzH/qxKDCipSrfllU9oI7G5GZHcjAnP4nzCMh3Pg+1z55afuN8GC8WdlHPh/AJ/Ah0aMzWluv
	h58Ko2UdvBcOkHa5YXhz0YmHe6JH2qALYKGnI0enrCP7Y0kdgsEmh47h9/QWl1qXGGJVJ9RxnhL
	ku7wkarbpSUqo668jCOH3J3W0P2CSo47xlIn+TFb34X6X1SFqgEZngUXHOQzMaSzpjw4dllmQaT
	O+rnQmFOnPRI14qpt/Gwnvh1nWcN2xFftRixYBWmZ9rVM+w==
X-Received: by 2002:a17:907:1a8c:b0:c59:9709:f352 with SMTP id a640c23a62f3a-c59970a22d9mr16098966b.46.1797628341384;
        Fri, 18 Dec 2026 13:12:21 -0800 (PST)
Received: from mail-ej1-f46.google.com (mail-ej1-f46.google.com. [209.85.218.46])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c59986014c1sm1356366b.74.2026.12.18.13.12.20
        for <virtualization@lists.linux.dev>
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 18 Dec 2026 13:12:20 -0800 (PST)
Received: by mail-ej1-f46.google.com with SMTP id a640c23a62f3a-c55ca0025c1so415648966b.0
        for <virtualization@lists.linux.dev>; Fri, 18 Dec 2026 13:12:20 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErGNfUnmHy/WlshrfyNOOoydMpOJjRenSlHomJdDTzCfC2jnk4RtrMKjHczB2rw6e8Ox7f79K2F2BK4iPXpcTA==@lists.linux.dev
X-Received: by 2002:a17:906:99d2:b0:c52:701c:eab3 with SMTP id
 a640c23a62f3a-c56a3781140mr474633766b.43.1797628340420; Fri, 18 Dec 2026
 13:12:20 -0800 (PST)
X-Mailing-List: virtualization@lists.linux.dev
List-Id: <virtualization.lists.linux.dev>
List-Post: <mailto:virtualization@lists.linux.dev>
List-Help: <mailto:virtualization+help@lists.linux.dev>
List-Subscribe: <mailto:virtualization+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:virtualization+unsubscribe@lists.linux.dev>
List-Owner: <mailto:virtualization+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261218-work-pipe-mutex-legible-spinlock-v1-0-363587629cf2@kernel.org>
 <20261218-work-pipe-mutex-legible-spinlock-v1-38-363587629cf2@kernel.org>
In-Reply-To: <20261218-work-pipe-mutex-legible-spinlock-v1-38-363587629cf2@kernel.org>
From: Linus Torvalds <torvalds@linux-foundation.org>
Date: Fri, 18 Dec 2026 13:12:04 -0800
X-Gmail-Original-Message-ID: <CAHk-=wjMxktsdQ=_9e2pT4V814rPpK4eM6Y4s-SznC5qgBFCyQ@mail.gmail.com>
X-Gm-Features: Aa3M54o95HNiAYG1zexdfcRGdsuHP8w27qUlDj0SQ9b4LELZMjN_mhH_6d3haMs
Message-ID: <CAHk-=wjMxktsdQ=_9e2pT4V814rPpK4eM6Y4s-SznC5qgBFCyQ@mail.gmail.com>
Subject: Re: [PATCH RFC 38/83] splice: don't hold the pipe lock across ->write_iter()
To: Christian Brauner <brauner@kernel.org>
Cc: linux-fsdevel@vger.kernel.org, Jeff Layton <jlayton@kernel.org>, 
	Chris Mason <mason@kernel.org>, Josef Bacik <josef@toxicpanda.com>, 
	David Hildenbrand <david@kernel.org>, linux-rdma@vger.kernel.org, linux-s390@vger.kernel.org, 
	netdev@vger.kernel.org, Alexander Viro <viro@zeniv.linux.org.uk>, Jan Kara <jack@suse.cz>, 
	fuse-devel@lists.linux.dev, linux-kernel@vger.kernel.org, 
	virtualization@lists.linux.dev, linux-unionfs@vger.kernel.org, 
	linux-doc@vger.kernel.org, linux-kselftest@vger.kernel.org, 
	bpf@vger.kernel.org, linux-mm@kvack.org, Jens Axboe <axboe@kernel.dk>, 
	syzbot+002fb7b2d0bc53bf7e75@syzkaller.appspotmail.com
Content-Type: text/plain; charset="UTF-8"

On Fri, 18 Dec 2026 at 11:22, Christian Brauner <brauner@kernel.org> wrote:
>
> +static inline unsigned int pipe_end(const struct pipe_inode_info *pipe,
> +                                   unsigned int end)
> +{
> +       /*
> +        * READ_ONCE() as a watch queue adds to its pipe without the pipe lock.
> +        */
> +       unsigned int head = READ_ONCE(pipe->head), tail = pipe->tail;

This reads really oddly to me.

If you need to read the pipe head once, then read the pipe tail too,
and use the

        union pipe_index idx = { .head_tail = READ_ONCE(pipe->head_tail) };

pattern and get that head and tail atomically like they are designed to be.

                Linus
