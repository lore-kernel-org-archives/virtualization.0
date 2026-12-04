Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.214.169
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796402359;
	b=OjtHZn3Tmed+Re/FUFN0jonpEzBN+I4ckQOXb/bRTQDqTcF6Zywd4WrmGjtkbF+bo+D3
	 3wMs6uxHTKg6ocIwhGjhbuRbs9SzxGrh+0FNVK2FQEF7uHYONCrH0xkKd9Lv222ekq6a6
	 b7nwzKHOjXCsblmA1qmUSV//klUj12FVHqFfAbraNvlkLb45yyL/K3fjy7tkMo8TYMC1Q
	 dC4Sh+vkRoNzfaCNcejRXRCczVr5U+YmGs9l7tiKbnI0WYy2lZSFZBXarjAdhoJDZRRAW
	 fNxvLAYCjzisJvE0uVhBMo4WwAiwFFJ8KFZEYU9g387whPV1PsqMgvXzXWTLFyxxrZw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796402359;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:From:In-Reply-To:References:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=V1nwuMtMK06qpVhJy6S6ugCsI+awKPfpr3e7V4LURpg=;
	b=qabQHnrE7PtNgyxvOpmlBshw1ZXlNWJhPgwOiUqnAqz/LiLLhAzP1yfF/kuXnd8ZR6PJ
	 btkxCkJaILoIbgMkuJKCKMDBvGMyrkU2kNv3C6iplqB91bRD3luOTSqOiAmw1eQHhsU2Z
	 RjPBwvLOQUvteRBi8x+X5LyAc+EeTor23iNB+1G414ulhOQgBb4m2l370vBZLxmCnCRet
	 Ged06ivhVKNHcjc3q1zeomEVltQl4raxQAfI4SjIJc0xXDao9Uq/tEEPAps54jvmYAe8N
	 BWltywz4D2IlzthiIZp8liQePfjeEd/95CpWNoRgWliCtfN6LSHxGdfAM6RvDjH6xvQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=ikotaslabs.com;
	spf=pass smtp.mailfrom=ikotaslabs.com;
	dkim=pass header.d=ikotaslabs.com header.i=@ikotaslabs.com header.a=rsa-sha256 header.s=google header.b=UK0m543q;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.214.169
Received: from mail-pl1-f169.google.com (mail-pl1-f169.google.com [209.85.214.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E42D8606A32F
	for <virtualization@lists.linux.dev>; Fri,  4 Dec 2026 16:39:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E42D8606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=ikotaslabs.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ikotaslabs.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ikotaslabs.com header.i=@ikotaslabs.com header.a=rsa-sha256 header.s=google header.b=UK0m543q
Received: by mail-pl1-f169.google.com with SMTP id d9443c01a7336-2f03eeda984so7088545ad.2
        for <virtualization@lists.linux.dev>; Fri, 04 Dec 2026 08:39:18 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796402358; cv=none;
        d=google.com; s=arc-20260327;
        b=HcFPREYMedBl0vGqLO/dtEO+YSHwWL0IJQnMstyS9CncdFTYj/M/3l1loWZZO/rkGo
         WDTeA2bLHRhczXl5LMNzlTI1G+EC1YQV3vpzr+t78UCeLmRX7ERPlGYAT2pwI3eoQrME
         FWUyVVgCDRLZI9PreLB0UpzqX0tvzzCdl+LVT65x5utOsMtjCV+9tBo4gIZ+u2iiiIQ2
         BY7lEfm8u9TGyzXH0pqYltSEhnZQwo4wQgdl/wHofU9zC59cC9wjQGK2fXOHJG8dyPKL
         d/7mHSWZkI7akbsj/zUEBqqPgL95JPYeU9QNBHDsczHYuEpST/AKtQbEovrFjz1jZyjC
         DFkA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:references:in-reply-to:from
         :mime-version:dkim-signature;
        bh=V1nwuMtMK06qpVhJy6S6ugCsI+awKPfpr3e7V4LURpg=;
        fh=UtvrwYNnTtoKgRCGeSzk4Zx+jFiANW3oFYWA1xGmvw8=;
        b=DvCNGkan0nAcE1RiAh+xs68jxlSXt1A9wk1C6A3IZVB08d3DQ8pTot0cR+YztBr0ts
         cDW+GLe2hj25aDZdcRf4ewMxfUkQNdi8iTKl+GczP4mbYDHiuwvn7OzqdHGvLHQYPsj5
         YVs4BL8K9S9aBCtZmrKhkb5IceyNkhBqiq4jZ0ke/Aofsdne2dVnbEo6XX1Z/TjoX0QI
         4lpg2X8/zAvQ0rO0KNl1wI6FE5NluCIJ+PkvXUmJ6QqVaUhE70CAYpqMQKT/Dl/SV2gA
         hWkleqRfvO4kIVyzkyzJ9jfWmDojy9hVpGfAdNv3yUofYC8GPf83c0eZ3GmX450870Oa
         K4Qg==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ikotaslabs.com; s=google; t=1796402358; x=1797007158; darn=lists.linux.dev;
        h=content-type:cc:to:subject:message-id:date:references:in-reply-to
         :from:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=V1nwuMtMK06qpVhJy6S6ugCsI+awKPfpr3e7V4LURpg=;
        b=UK0m543qp1k5hazg95Tl0fal/bHPmokWamgIREJiNa6TFnMGWXifJNJKKImYaKkkE+
         d4Fvbza2Y4OLnkuSakwEXFwUl0EMPfmz2vKEKSVhKjtJyKi0C+7Sp+uDQCt/ce5yJo0o
         ojLyqQIfn7p8u5XXUCI8pZd7rohqR1CHly1aHAnZuaQzHtPpRAn1MlLlRrweiMBfJeGo
         H2BDFrVvhaFw1mQnJwyGJL+3djhI0O9SAJJpSAAkly3n8vtGXbulxV7+4DT7UVVPBQA4
         F2n7jQb/djYe86COnH+KRlzOL9iOfH4jeqkSOdx1AqG1IeTVAroSsuG8vGJnXkEhUhQY
         HuYA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796402358; x=1797007158;
        h=content-type:cc:to:subject:message-id:date:references:in-reply-to
         :from:mime-version:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=V1nwuMtMK06qpVhJy6S6ugCsI+awKPfpr3e7V4LURpg=;
        b=OSyv4OiA/MjkhBb/l4xY8m3Ur//1ZTMqmJCf6aIS3YXrEKwVM4vhFw5NCAlFQYKchL
         7snRgjL4jveInWUQy4l1+1SKJpCBAYrG9WDbBErKYHABPPe79CLy84Ejm33xjdR7AQKA
         hQgbcOeKfkDweE6YclRQvdlnjccvSzlYJLeeFwlbM/Z+xKMm6nDxeiOJt4hywAaynV9d
         koj8gUTLNacqm45MNojiyNm+H9LDiiCwnpPQk7LLBPr777kr23PwbdW08Rlcb+XFoiqY
         5YfONC8ImlspYA8xTqoLSDfbFHpV0llagY2IzO4PCu5f2wSzUPFLb/i7vII5Avy8hP7i
         4l/w==
X-Forwarded-Encrypted: i=1; AL+hErFHJ/Y/IAWkiiJOf1WtfV/L+TaarfUNK9VmB2Eqj8YaOfiD3ZJkkUiY0GhaNvs9QYMuog1cRTcQrNQIJKfrTA==@lists.linux.dev
X-Gm-Message-State: AB4q+uFLotD51ponQQDCNeFptFuXBvsNrXk5LHUIV4awM64idfyINBHk
	MmeocEYPFq/xgy6xYDJmT4JFPXtE0UZiKN/3f29CExz4H2T/trs8mlbpt6giBWOkztPimsDOjGS
	+4/97bGTLPaOnE5ykYM1cGZE+E7omZKFqv/mreR6aF6E=
X-Gm-Gg: AZFdTZfVhAiWYxcjeLGKWg7oC4cvzklflHwdcLJw3uUKvB13uXrA2ZOg6EecwT3/ZTH
	MnTdekbPmul0TEfNfFIZ6yoRRSxEaDAwhUXIetdRQwmq4vPINJc3r8BcMSrIzSfmg6TqygHE87j
	NL4HRKvUpuX3/w3K7Kfk2Ph+3VZO4L2oYP03VoY32epxwQDONNX3HmVoa0/iyHEs9sQG/71foGZ
	IvoYHGxq1j0S/7jR/33m5cyKbIoCmDJ3dz+BcKXbHB+Qden0IPwC+s13UVv2/rH6iR13gBz2UeI
	eiuDzfOq8j0xALjWe4yOHWnJcf4lNZydi6nWwKKegRqPSidT4yPMGuRZt9P1VIP+VaPSFrWcyvT
	68lVGkvoPw7xZ0mCmC0egMm9dxp6bc00sDp1TzseULiwVSZcL3fUWcay0sD4NC62Q4Z5xodluiY
	7vk3dav/Qyxo4XyMGAJRJq/3s173J22gjjuc7q1erwdiJurxaLhxzl
X-Received: by 2002:a17:902:e949:b0:2ef:ee1b:8e52 with SMTP id
 d9443c01a7336-2f1ba19b7d2mr21712725ad.32.1796402358152; Fri, 04 Dec 2026
 08:39:18 -0800 (PST)
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Sat, 5 Dec 2026 01:39:16 +0900
X-Mailing-List: virtualization@lists.linux.dev
List-Id: <virtualization.lists.linux.dev>
List-Post: <mailto:virtualization@lists.linux.dev>
List-Help: <mailto:virtualization+help@lists.linux.dev>
List-Subscribe: <mailto:virtualization+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:virtualization+unsubscribe@lists.linux.dev>
List-Owner: <mailto:virtualization+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
From: Ryosuke Iwahashi <ryosuke@ikotaslabs.com>
In-Reply-To: <179640224249.3305.2809250812772533091@kernel.org>
References: <CAN2NGG68dKx9L5sezmDhBNizJVAMGUPEnY0S78---NLRa-frUA@mail.gmail.com>
 <179640224249.3305.2809250812772533091@kernel.org>
Date: Sat, 5 Dec 2026 01:39:16 +0900
X-Gm-Features: Aa3M54pKlgrmSa4MFWsd49Bmd-e_jT3W8PbBHEaU060L1tRLPXw8TAXDrWc4520
Message-ID: <CAN2NGG5MQMDDwCmQRxLEwOCpjKHRPv6rhhnWFo+v0+4u9kJcjg@mail.gmail.com>
Subject: Re: [PATCH net] vsock: avoid narrowing the receive queue length to int
To: netdev-bot+sinfo@kernel.org
Cc: sgarzare@redhat.com, bobbyeshleman@meta.com, davem@davemloft.net, 
	edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, willemb@google.com, 
	horms@kernel.org, virtualization@lists.linux.dev, netdev@vger.kernel.org, 
	arseny.krasnov@kaspersky.com
Content-Type: text/plain; charset="UTF-8"

I found this during an LLM-assisted review of the VSOCK code for
kernelCTF. With 2,147,549,184 bytes queued, a one-byte MSG_PEEK
returned -2147418112 on the unpatched hardened-v1-7.2-rc5 build and 1
with the patch applied.

On Fri, 04 Dec 2026 16:37:22 +0000, netdev-bot+sinfo@kernel.org wrote:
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
