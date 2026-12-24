Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.46
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798093388;
	b=YmMRfsPYoc4XrWPwa9ZauKmgtn9UMz3u/DiaICrDlI/n1F2z4Aa2EJ2MEJhlhxtQDa7p
	 baJrtm4mepP0IC8b3W7odgky8s4HhduaLV7SYVE0z0AqOxM5UxNJBtH5DY115o2eVsodA
	 6w02P241x9XjfES2MGjiNO/Iy6WYwoMTwI1xJLaFIQbximJ4PW/OQhv+nLGZFpruqTQtm
	 Bg+5teOlv0J3nqInre+c+L+X/zVS/rV0tmY7wx7nKyMLXo5ggdM+sBfD0yGLDTzKD1F8T
	 Lg57MBC+Rvido74LFkPIskssW4m9EYchwpvvxJCTkZsia9dYB3T4fanx3f1lYrZY4MQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798093388;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=kh8IP/vza58Fl2SBZ25PxxtFVVEG/x6t1hjgRQ4SCUA=;
	b=u5LnTasT7cRhwrtFkSIHaCgzE6x1EmULgJ5wpHi3BfAWZKsXP9JlChRI6CITrP65AgqX
	 E9pFHqGiSjhlGhfDejYvx4V99OjLKzRj/BZLKah5J+pF9BF+a8sUOCaCoctEGVEiCq/bZ
	 ZXtS9oroCA1K2NCvt+YOaqu7gYfPdLrsoLLSVxEqSHqquu0tt6LVwrOkOr0a62ynmZjvM
	 4H9EyhyDwIRUaRXWIvUGm9S6WMRPT2bxedRa1enQY/BQRZ7tYLKHYHMcQpqH+ZcdDUiLz
	 +Dtw0UuzqLEYW4aNp1OTlz+a9BDy+H7p+4hfnMKv1N1nbNcFMliy3qYoEeC42R6lVTQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qQWjScdr;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.46
Received: from mail-ed1-f46.google.com (mail-ed1-f46.google.com [209.85.208.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6537C606A31F
	for <virtualization@lists.linux.dev>; Thu, 24 Dec 2026 06:23:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6537C606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qQWjScdr
Received: by mail-ed1-f46.google.com with SMTP id 4fb4d7f45d1cf-6d02bc3dc44so2782833a12.0
        for <virtualization@lists.linux.dev>; Wed, 23 Dec 2026 22:23:08 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798093387; cv=none;
        d=google.com; s=arc-20260327;
        b=Fg9pJIciZ3+IOHuRzYEiVt557DAVWw2TdmiXGCjBc6p/CrdwqlSdNLESfr60jfzy2U
         QsflQ1A6QbFIdFs4U4w51urtQxdoSAliYhSMwasQcoxgLPJpjvwjZNslm/kOW7hHnQK2
         SE6Mme1zFWbGilRVlicOkOMnreLu/potPOqiZClNTxbkJefxAUz9n0Jx+/39VL04MmOp
         +mi2uiFwaQUZwo6naI7p+ro79e5XmE5te6+KabLDXJpUaIyMEIXMOBSrv5hYpHnOBjYU
         ceRF6FZTDtlBy3+NyevDsUQ1c+tWxtn923VV0ExcQvPrEHxt/9xHxoZL3OrRStOkT0kC
         le1A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=kh8IP/vza58Fl2SBZ25PxxtFVVEG/x6t1hjgRQ4SCUA=;
        fh=TYZG9EAf7Jwc6QPS1oydl38CP6KGQnv4akD57fCfeZk=;
        b=knnc0G4GUI42K1/vUVC5+FYr4YuaGdxhhn/CcZ64EG0TtgP5gAtIcBjlcbV34qenVL
         2vVsglrSaoJ0R5jR/CwY/KkM+b7u/qcJvg+fYMDqEP1fptYuNePjuIs83+0yu+JAMNV9
         5MrzMz8DTm7lkoLpCYQ6uFYgBl/n8vdiN5bbxN08IZwWfAXxUGfGflc91Y7vc3ZTElki
         dnWRILMVPbGC8AHPi9ESEpTlgAdrP6piB1www5MJk5bCdstR6bxgGTV6j1zxGNrFRS9b
         Yo0wkzRXQgdGQu0BWnc6msZ4/qvNGkvAQPaOb784MEZfuaTjIcPZi2DmV6usrwPe85jJ
         C6Fg==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798093387; x=1798698187; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=kh8IP/vza58Fl2SBZ25PxxtFVVEG/x6t1hjgRQ4SCUA=;
        b=qQWjScdrZz+pu4mD/A3z4CH2ZUqTUIHtKEprxR77pOrAdnGEUuFiD8k6ZXruVHXzlW
         URAy9x1IQ94pfp8qdJG1k55oQgs2XHqLWirRTYOBa6+QsCKOCdzEw0vwpUn/15edAwdM
         G1uVRJ49hkFVnv8Ja8f25ue7i45DHF0VyW42clFDMRYQpA41PKV5S8jozMLo7Q7m2PBi
         iRKu/oa9C2aDwkejt2Q1rGSmfC7DWAUf3MB60QBtJdntHd8fQ/udqzGsfip6DODipBiH
         l5JpZbVOAD6ER/dT9sPwHT3jXB0rEtWUIBMLFEdjBkMIECLq4HRftNJZreSVUpyCeMTO
         IzcA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798093387; x=1798698187;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=kh8IP/vza58Fl2SBZ25PxxtFVVEG/x6t1hjgRQ4SCUA=;
        b=hnhaMNuoEtlx/gcH/riZyY4IwVzc3ugmBwbao//1qSjMaJu0bM0FM5ag/RjX7zjwSw
         JcH/GS1gpG7dduyjXo+C2DkPdJwvhEE7OVc7hojJP27NdeMRMoiu8DlW17/3R+aZL42j
         tYDrBd85Npln71yUTtcgiRokunPLuUh6VdQQHTbWSiK8UeadMcSRgp6Dwbp+VZigqYIO
         y18kZKcLtxF+i9rT9tR9LoMeEbw+fKXNoykpA4QImtkBFGMUYXbPgzhmzBclF4KQYsVt
         xA3qJZyZYxNRDCPSghmVJcrxs4qZe9CT6f0rBP4H54WPZ7aC7HX1gBGptc8NOYFYhQX4
         R4Nw==
X-Forwarded-Encrypted: i=1; AL+hErE2SdV3ZxqEZ93G1JT2GZNDsFlMQKhWf0bkjGIlWHa21salSO+A50NlXBo0QUU7AfyIwIAyQcQBR/PTJyPjPA==@lists.linux.dev
X-Gm-Message-State: AB4q+uF0loWzjW5YT6v+fV0Lktri5a6soymhNSXLrkZfSounHVYvNzx0
	qyUnuzFxTasELsK9Uc3SLtb863W1YaZl7KiDtLCC5ZrALjHFEzq30wi65WaOb2aCRngS1ajclFA
	+262vHaYQGTPqJ/2WHvh4m7EoFgO1X+s=
X-Gm-Gg: AZFdTZfhTDfogF+ufkGMjmuBGWpVI7CroXMA9mszGuTaq8wV/l4IfD6Dqcp7qPcfy+V
	KzXXD6sPR0VZQykSE3W8d33BV0OZidiPnek9iiubUBJamWAEGQDFSedQjPMGyIUngfqwchKfdc0
	A30nxxlFe/DNvztm/EzE8nmBFRe9lXP9XGocDwfPTlFExh0Yeuna03db0c5AmdLxwHXrDwTACb/
	yVH//iO1qwWvNKjJpC9rPHGMFz5Ygti8Dn10KQgOOpf9duOmZg+WJaV5BzHdVK0FWYWvI/f3K5X
	8wYCb+JX2jP5HUtsHEuCslDsA+j4TmTwRHDf80SnGJfVei7o3VoPp/rURnT23sw+tK1yX4Rw5kl
	+4AQyKpqpPz3AUTWbSJQqKlCj9HBTqrHn62l7ejkIKxU7nmYv2bY+GFd22OTAzZEXXM1NkNNldy
	MxYmg71I7WktHDjls=
X-Received: by 2002:a05:6402:444b:b0:6b7:f00e:5e56 with SMTP id
 4fb4d7f45d1cf-6d2fce4bbfamr4632684a12.1.1798093386483; Wed, 23 Dec 2026
 22:23:06 -0800 (PST)
X-Mailing-List: virtualization@lists.linux.dev
List-Id: <virtualization.lists.linux.dev>
List-Post: <mailto:virtualization@lists.linux.dev>
List-Help: <mailto:virtualization+help@lists.linux.dev>
List-Subscribe: <mailto:virtualization+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:virtualization+unsubscribe@lists.linux.dev>
List-Owner: <mailto:virtualization+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261223083546.248970-1-quynhanhhh75@gmail.com>
 <861d40964ccb42293ddbb2e2396cd011e311652d.1798075773.git.quynhanhhh75@gmail.com>
 <179807665242.3287.1563798380342894016@kernel.org>
In-Reply-To: <179807665242.3287.1563798380342894016@kernel.org>
From: Anh Quynh <quynhanhhh75@gmail.com>
Date: Thu, 24 Dec 2026 13:22:54 +0700
X-Gm-Features: Aa3M54rp0UAen9nSKoM66sAd-bum8u0hEMXTidhcBzUVG3m1qfDWQ39_ocDVasI
Message-ID: <CAOzJNUQKhFYx-za6ajororvyRUxrF9Q+yUPWb=WB4M18vodOGg@mail.gmail.com>
Subject: Re: [PATCH net 1/2] virtio_net: validate the device-stats reply
 before parsing it
To: netdev-bot+sinfo@kernel.org
Cc: netdev@vger.kernel.org, virtualization@lists.linux.dev, 
	linux-kernel@vger.kernel.org, mst@redhat.com, jasowang@redhat.com, 
	xuanzhuo@linux.alibaba.com, eperezma@redhat.com, davem@davemloft.net, 
	edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, 
	gregkh@linuxfoundation.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi,

Thanks for the feedback. Here is the missing information regarding
this patch series:

1. Discovery: The issues were found via manual code inspection of the
virtio-net hardware stats parsing logic in drivers/net/virtio_net.c.

2. Reproduction: Yes, both issues have been verified and triggered
locally using a standalone userspace reproducer extracted from
__virtnet_get_hw_stats() / virtnet_fill_stats() compiled with
AddressSanitizer (-fsanitize=3Daddress).

Specifically, malformed device replies trigger:
- Case 1 (hdr->size =3D=3D 0): An infinite loop in the parsing loop (`for
(p =3D reply; p - reply < res_size; p +=3D hdr->size)`) because `p` never
advances.
- Case 2 (out-of-range vq_index): Out-of-bounds heap write in
`virtnet_fill_stats()` when calculating the offset for `data[]`.

Relevant ASan trace from the reproducer (e.g., vq_index =3D 0x0005 with
curr_queue_pairs =3D 2):

=3D=3D2077=3D=3DERROR: AddressSanitizer: heap-buffer-overflow on address 0x=
5160000002d8
WRITE of size 8 at 0x5160000002d8 thread T0
    #0 in virtnet_fill_stats (poc-virtio-net-stats.c:279)
    #1 in __virtnet_get_hw_stats (poc-virtio-net-stats.c:298)

0x5160000002d8 is located 32 bytes after 568-byte region
[0x516000000080,0x5160000002b8)
SUMMARY: AddressSanitizer: heap-buffer-overflow in virtnet_fill_stats

I will make sure to include these details in the commit messages if a
v2 is needed.

Best regards,
Quynh Anh

V=C3=A0o Th=E1=BB=A9 5, 24 thg 12, 2026 va=CC=80o lu=CC=81c 08:44
<netdev-bot+sinfo@kernel.org> =C4=91=C3=A3 vi=E1=BA=BFt:
>
> Hi!
>
> This is an automated message. This series looks like a fix, but its
> commit messages seem to be missing some information:
>
>  - How the issue was discovered, e.g. hit in production, hit during
>    development, syzbot report, manual code inspection, LLM or static
>    analysis tool scan.
>
>  - Whether the issue was actually triggered, or is only theoretical
>    (e.g. found by LLM and not proven at runtime). If it was triggered
>    please include the symptoms, like the stack trace or kernel messages.
>
> Please do not repost the series just to address the above. Instead,
> reply to this email with the missing information, so that reviewers
> can take it into account.
>
> *IMPORTANT*: If you do repost (for other reasons) - please include
> the relevant info in the cover letter or commit messages.
> --
> The evaluation is done by an LLM so it may be wrong, if you think
> that is the case please reply and explain.
