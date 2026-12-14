Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.176
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797241473;
	b=MeyiDPdy5fl5U+CXVtMccosApzjvAUvJjb0czyj//mp+XhKiFBhOogBNjzTTsSUrfk5T
	 lw2qVOh83Ng/1w43kc/y0v+PsMGhqNQtYoz/xOdgpT4VooSZiaL3WzV1EFDjKOf61QYQP
	 sAj17FYpKfhjJqY+HqWrVG03PpkyT0nqvdLlT/TmxoR7Z7Z92Zryje9uCebr9tzu7t+PZ
	 NFi+INsqGpXWx2X3zXuoE5wJCeHqa+vx58dLavWFDTR2iJKCNxSQj/cQB4o06sejRMimy
	 Mguc5IIS0FAc1muVShgF2VJHNoNJI56KCwgtWWsrMkj1Q2Kmdz0/gIjXkkk3OAmQ39g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797241473;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=AszFnPGnV26Tr0HVo8JwDGXCagm9uqbH1UVrK1a7csI=;
	b=H6CVTqsVFO85CRXu/ii683gFwQ1muDssyFlDeFnvo4gqLl0/4NdnF5PQiVxGSIepKmRX
	 IPnY7yTYvR9OLy8v9vIjSceY968IgrAe4T7j/hkfcw344b3OHPNUBRzCbgF+1QbBMxzG6
	 Tzo1Eo9y4IPmMFpX2m+vquhSpCkRwtzSQDfNWZF/y/OPGOfhryxkeKHaUW5Swrdw3/uxC
	 NfBvmHAKyxf5npH/Q1fICdPXMApwk0hPSQh5PJWW4RgaQzX37Rqb9HLwk6bX8gIiWJ3XI
	 TEv0XvCSTgxTGClWfl49iCCIBN2GBKu4OD9pOhhrRHkCnYqhd8YorzfFhSfnDtdYqCQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CHLnjuyc;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.176
Received: from mail-oi1-f176.google.com (mail-oi1-f176.google.com [209.85.167.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 97E97606A329
	for <virtualization@lists.linux.dev>; Mon, 14 Dec 2026 09:44:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 97E97606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CHLnjuyc
Received: by mail-oi1-f176.google.com with SMTP id 5614622812f47-4ab8cb2a6e4so1903409b6e.0
        for <virtualization@lists.linux.dev>; Mon, 14 Dec 2026 01:44:32 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797241471; cv=none;
        d=google.com; s=arc-20260327;
        b=em5quwJuU+/ksfI/8DtjXNgZHUfPLt/yuFZ2XcMJCFwUDIRIxedGUVON/l2sxScZDw
         6lUfJ2+LbNO5U1QS9Mdst26Ze8J35/9mqRm9FXCjAxJnw577LTBn6tSR3bt7EkwzmojG
         cK4vxeh7SiRDGRrXvSTPJnwHVI/dIQYg+B2Hk/yee+9pRI0vH/EBoPk0pUH8XNEMnWzQ
         zXmcRYq+uCLeEJpbw/Ys1bD81cZsd5L6NZN6RPe6sE1w3n+CF/55sVxi0MULAzQeMi5B
         F/9HF5TIgdHOzXDwf+zYNjrJIGOme89ImiDN3tvdTBXpbsElEocl99wE2oTwXlkNIoUf
         gl2w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=AszFnPGnV26Tr0HVo8JwDGXCagm9uqbH1UVrK1a7csI=;
        fh=SrqXGN9bSkSjKlZWYJoMDNjXmXF2J35JiSyCXJHELh4=;
        b=swOg//X9VekkMn4oNQ6ELodlEzLw2yj3zZUJ2fn+8Kk1ioZPUdnShWzKYP4NVsO8QN
         2sPnBT5cQDjCASqraZe2i7p/j8OTmrpcu9cjwIx1fj0WKEsEnQ8TNRgsjp5waNpjJIrL
         aQOSqAbbsPzjTJjwj6Trl95w7iDUUpQPzdqcDLMUlpaHv0lmK3M8plGQtysGS2kJpSZe
         ToxEQuZu+BlyyDsv/gzuKMLUv+xXOt6gliAVGOxjmGxg7dhjOyrSxA4S6ARETY1GCG29
         S+TkseI67QdfYRGuasKkXVt9E6ul+gNpl6Whre0UZSRzKNcYqsMScDuch2EtjzjiUh1B
         kJrw==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797241471; x=1797846271; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=AszFnPGnV26Tr0HVo8JwDGXCagm9uqbH1UVrK1a7csI=;
        b=CHLnjuyc4M0WYcVUW84xljeq7ShCjKIhYQpIBKGWwP61GGgbFQBXGIFitz1nWUOeMu
         60afmYIlLZsCdu8LzZwttqw5yOgTSaVPldI/BpWttH5n0LI6rJfSOacXSQa/7BRFXGbp
         0Z29pW3iLuGMllktpxiWKOfVoC5AL8ALZRT5WKvIPFR5QDAK0dAVMI+dhSc4zt145MPh
         BNQn/lI1lAZcqKA96GD/8He3KGSRU5PNHwLazC5pTIM9aJ9Ux2aDA2vuY08hbpa4C2XW
         SvUlozVCbz2YchEtGPLAmTt7AZ+s1bLKXlJtD0gah6IN4qySnD2QhAZ93WLvwpk+0vFD
         sxxw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797241471; x=1797846271;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=AszFnPGnV26Tr0HVo8JwDGXCagm9uqbH1UVrK1a7csI=;
        b=RTS/4wXL6RsPrv0IAji/sFXRUIEaLqkE2F8hsqJ+VIqhup2K58+CH7wCiUzSVrdE7w
         qUYtf1xqa6Ti0GLJAuVvh3gZPWw4i61m72W6WhsC4mdKFkaDbT7f0EIn+a59pNpb9Z9D
         ylQ5GxKOq/TZJnCUbqpbO/kBy4i7h5ar0zc0PKX1aMSQWo3579yz5O6RylWKlbwGOMFc
         InWGiF14Fv18D1N0JhqxY4ZvcS6dDJ5Ii6NPLfWunqNUMuzcRT1CL1q0aW40rHTCQ4V7
         BSnfakPJ+Pxv137gE/Tz93G4p8B4FFAKsQZ2LGjzc6dV5sTjdW6blLu0L0pcCaImrDrO
         n3sw==
X-Forwarded-Encrypted: i=1; AL+hErE9crZl7lg9WIjdYx0xMQzcwrRE3FTgd0FNDkvljaa08AaIKzUo70ns+jZ0mrdcZ813Y7GTxYs+qkHvNodZAQ==@lists.linux.dev
X-Gm-Message-State: APuU4Z/bULXXHBhTcQI0RX5SY8pRs7gg3L6v9VgWkmUZVOruv/9kcXpe
	SHnpviNkZDenY5oswHGkO8xJPp6kR3t7KmbbC/Z2TYEsWs30+/SYgoAJa5AKaRkWsTed4K/2WaD
	c2GQ54uHB1fpZJ84M01mZTCzXWq7RFjM=
X-Gm-Gg: AZFdTZewF04ab4SN+MoMfsC+Ot+RN3Ei1+tlmQcDeDjyeROgHd9Vq10Xq7XwbLaKP3e
	TBjpGAWdQxDVtH+8qN+DBqWl0GEookT9b0G+mfIis1h71+QBETEwAyfEGROF/8PiBqrlzfQsrwP
	1aOc067BLCQF/2LRpOziGA94H7TkRVsRVU8ZUWK6zQeFHAJLWTf+cRsu9kFRrnRU9sYis4OjQZo
	Tgeu+7BnBhqwP2CLlL3+my8ye1CJ1uCffpPNs3xLUmuUcEcvalFgcgiIrnTXYMRlOTqXncp3rT+
	IvYJphiZCHgpujBZTVdbNYuPJgh+exThI74h8syOBeLfYckCa/uYxa+ACLwfnnUCrHeuuq02rLj
	huZg4RZxyJ63cz6RgX4d5iJ1e3htvQfDzEIE+lIFCsPvW+wO6ncGIj8ztlDrhGi07OwfbYiQRLy
	GebDD4C9gd75LyUWlZRyPUxkG9umC6cucDkPiLh7kCDRrIVg7XbMPkVNei8PxsIqSgOdrd6kN7f
	X0=
X-Received: by 2002:a05:6808:1925:b0:4fb:ac9b:b06a with SMTP id
 5614622812f47-57fe9b94498mr8315107b6e.48.1797241471535; Mon, 14 Dec 2026
 01:44:31 -0800 (PST)
X-Mailing-List: virtualization@lists.linux.dev
List-Id: <virtualization.lists.linux.dev>
List-Post: <mailto:virtualization@lists.linux.dev>
List-Help: <mailto:virtualization+help@lists.linux.dev>
List-Subscribe: <mailto:virtualization+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:virtualization+unsubscribe@lists.linux.dev>
List-Owner: <mailto:virtualization+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261214091815.82054-1-megia.oscar@gmail.com>
In-Reply-To: <20261214091815.82054-1-megia.oscar@gmail.com>
From: David Kahurani <k.kahurani@gmail.com>
Date: Mon, 14 Dec 2026 12:44:18 +0300
X-Gm-Features: Aa3M54qq_-TnsHEHOv_8b3LeqNnogmgbZyZQ2psr_4SQl5oNVKTbSSIGVXAfsSQ
Message-ID: <CAAZOf256kRhMkMBGcaz+MM7FQEZDaBAW9VHMHrDoAcTNTJBkHg@mail.gmail.com>
Subject: Re: [PATCH] drm qxl increase qdev->release_count is missing
To: =?UTF-8?B?w5NzY2FyIE1lZ8OtYSBMw7NwZXo=?= <megia.oscar@gmail.com>
Cc: Dave Airlie <airlied@redhat.com>, Gerd Hoffmann <kraxel@redhat.com>, 
	virtualization@lists.linux.dev, spice-devel@lists.freedesktop.org, 
	linux-kernel-mentees@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 14, 2026 at 12:29=E2=80=AFPM =C3=93scar Meg=C3=ADa L=C3=B3pez
<megia.oscar@gmail.com> wrote:
>
> Due to the lack of an increment, qdev->release_count becomes negative
> after Log Out from WM.
>
> Fixes: f64122c1f6ad ("drm: add new QXL driver. (v1.4)")
> Signed-off-by: =C3=93scar Meg=C3=ADa L=C3=B3pez <megia.oscar@gmail.com>
> ---
>  drivers/gpu/drm/qxl/qxl_release.c | 1 +
>  1 file changed, 1 insertion(+)
>
> diff --git a/drivers/gpu/drm/qxl/qxl_release.c b/drivers/gpu/drm/qxl/qxl_=
release.c
> index 06979d0e8a9f..ad95f682ca01 100644
> --- a/drivers/gpu/drm/qxl/qxl_release.c
> +++ b/drivers/gpu/drm/qxl/qxl_release.c
> @@ -279,6 +279,7 @@ int qxl_alloc_surface_release_reserved(struct qxl_dev=
ice *qdev,
>                 info =3D qxl_release_map(qdev, *release);
>                 info->id =3D idr_ret;
>                 qxl_release_unmap(qdev, *release, info);
> +               atomic_inc(&qdev->release_count);
>                 return 0;
>         }

I don't understand this code very well but in that case, I would
probably go with a bare language primitive.

>
> --
> 2.56.1
>
>
