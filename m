Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.45
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798483434;
	b=WyWykIVfQCwYoI1TGeMCZUpusNrccB95G3jL3GXHMJrgf46ixOtJT+sYHJuj87D/P9gO
	 wXAEztT1sPNsq/1DxwwhDXw6I06M9PLH8q4d/gQ4ZUKLxAteWrXCV2R2nwvPatAcFXB/p
	 ZlnbOOh+4n9BCdDRBwuutdMtFoIKFNJNYWXLKRNTIRM1a9FAdZzrj2rlmHXrJ8AbUXR5b
	 YXUC/rDlqyIo0uQl+TXs1Bb9zZRFGv1ckHbJK3Urn8wsGga9KBdnA04x1MagsaaDsoFAC
	 hGzUDgX57X2rOCntK+8hQEmBSyxsHN95mv/mv7fP+aWK9Nfh04r9XfB3Q4D4pzsQrBw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798483434;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=qG/IVHTZHplphsG9WOzWznoPbm1ZMJTeR+vrpeUuQ9Q=;
	b=nw3qGsXQ0+tOVIMMXT8Pvj8+AMPJNx1lZZFtcKds1HajJv2ZQ6Ve3PTExpQ+AkHhQ5f9
	 3hwmH+QHRqKuxgfFCRnWmduG/b11wpKWyk7nXm2w78USeSo7ox9GVDqjBG9Vn4W6V3ZLv
	 umIizpYGAl1krT9LVEg4c/1OxrZOH1a1xxMpjxNMx3b0JkjrBXFHJZEIMoK6uDFEQjeOa
	 D4q83eg0tBh6Ibn3xbZhe5GrpRt+F6Wm+qL6FOXXPsHI4vyhAjDRwFCxprcdwEKOjLUce
	 GFLpSgezVGQnPCLWf4yhWGCFXTuR7ALWtcZBh+6xzY8J+/wd9wbLR0VgbXVzPRrO5Gw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ETjU9jow;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.45
Received: from mail-ed1-f45.google.com (mail-ed1-f45.google.com [209.85.208.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 80111606A31F
	for <virtualization@lists.linux.dev>; Mon, 28 Dec 2026 18:43:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 80111606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ETjU9jow
Received: by mail-ed1-f45.google.com with SMTP id 4fb4d7f45d1cf-6cf0c1da5adso6279035a12.3
        for <virtualization@lists.linux.dev>; Mon, 28 Dec 2026 10:43:54 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798483433; cv=none;
        d=google.com; s=arc-20260327;
        b=h8eBEU9wLOSWseaAQV3jUpRGuj368JP1xxiAr3YRYyAITf4CK6NPFXGA5tpxgn+yVO
         UerH8xsX4i6GuSXFtoBEXJsO0DU+2qOXnECwjYXNaRzvtDO+nHlID+PlAXT/qCtbpvG7
         qJA8DgU/lKEx+gMmtXPc6jSaHPedshaBbnnq1B/exeef2GZmqVZ9lU9QfQEQoWQaa9fC
         C1sXcperh5pqB8NK1RpkC9+00kvbSA4Bq5pKfep6XTMy73LcT+GHGI2LzjGMc2d7El4R
         6Bqzp4CH46P0UgW1jBwBq69RzeQiqgJxK677JJ7o0x4TGfOpPhf0RyRxAU8KuB29l6Sr
         Tqig==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=qG/IVHTZHplphsG9WOzWznoPbm1ZMJTeR+vrpeUuQ9Q=;
        fh=KjYqmLp8XqS+N87DmoDFk7osHk7xRCxCj2KycR2o4QI=;
        b=TSv+ugY6EjqWCSeQjK1CmGq/AEymCtl9zJGxHztQKgmMzEZWT4VHmEark06VRJneoc
         eV91HfV6UcgJzm1aMkJKjILcEIIkxQHZG6g5mxANZhN4m4quNQcNaAP1vXp/xQ3O/qVU
         C7YMi4ffSKn7HgB1DilSVYTVhwgi+5sNwiR8I83kKOFxfj6kmeR9No/dxwyd0yOMu5Rg
         wrtdty5mUQaWO93pW0Yt7dWxlUgwxkoyq3UBPIeMANXFhALG9DtP0npuadnkPW9gN1cY
         V1pOvmG3XmSFehzCTEzTjVpd5A0LjrkgUXHIQ84ZpOFqEuFdJjpNZwLHH0GJZ93oNvoH
         NRCQ==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798483433; x=1799088233; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=qG/IVHTZHplphsG9WOzWznoPbm1ZMJTeR+vrpeUuQ9Q=;
        b=ETjU9jowtcGlApgxPBzRXiOL3IE5vlCIkNulOCYNcGZZz1D8IOul5GF+qcGuGrFIGa
         0CjazsL0zMJYbfh8THZGdOU8IS2DNlgYqt/duRNwd5qS5C15lp5YDoHXhe4WmHZzprhI
         k5Wxo2w2bgAnF0N+uBQCUmi31ys9u2sWvdj4z4S4BCUP3cd5/xfFHze1XdYJM3yCNjkZ
         iYC3HfSzHFq7v9vtUKS0DIC1gyOxD0K4objyOHP/QZcNgmw4+/esRpMZkCpsgxu3L0vj
         SUcOUzWA8OUVHzF+8kkaWYMWXg6ZOeoG7vcZxSWaYzVu4aF/4i6mSA7mIgasVZH1obDV
         oYVg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798483433; x=1799088233;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qG/IVHTZHplphsG9WOzWznoPbm1ZMJTeR+vrpeUuQ9Q=;
        b=IGHMVd2hLdCBAmIhQBAqGoJxsu/qQQChw4Oj/E0JqZgNqmNHM2goUKTK69KPEOJ0Us
         lb/42TzYAwNDC+Eha3OjUVToZBejJM24mW0GdqiXvv/rpGeE1kH8QPa98VynHCYp+2W0
         ZoOpn5S6mXaQ4waG2NArj6Cnt9yyVuJPNA9RoE4tC5/duXoPkUvFRHtDDuY3didbS7QF
         l5/lMQ9/JYYcEOU/aM2euLY/WUXIeZGF9tyCER6sRZOHXxeaJqh15PfJoPuBl1G6bBUW
         NfR8cVNgxBoRTRQ06Uwi4KBBCP1CgCm/7z3Wjf65d6EdVi7Jg2rs3+Q93NiyX3QXlZU/
         gcjA==
X-Forwarded-Encrypted: i=1; AL+hErFWfS6VvOjSnHNXxtR0Ps801Z1YzuSvrZuywGayGV43QSPnSG/v86dUU7i9422kthFo8OyacW7P7eKhWF5PYQ==@lists.linux.dev
X-Gm-Message-State: AB4q+uEUiZHGLOm3cfIlFObzOGYB76vm+P8Vdw93Gbu3canSEMN8aKK3
	+YzNfFI6FwhSnKGVZ6N4td5O+9Xi4za4K11V6XAZ+mBmmgpy3MNk9rU2AD5iea7ObaZH/RUTtBw
	JkzmQyIAPrk0oTwbn+1Jl0O1Jn9nkGVA=
X-Gm-Gg: AZFdTZe380vFSwfoq0zCbKBIuC2DbGPTYBCvhit+Ea6u/Wqx39MDxrHRW2slz3vsqfa
	4H7BD1e2VMgWuY1GreE7H0HnKUKlgm53Im7h2a/1gyN53OCicQTHFS+HofQJaXcobRslgqYuEPM
	otWFUhC4DRk4WrpTZTJfBU/wNP6QgDu2bIE9nU0jSh2dEC5gcP3JyeaTTFT89OuFok/tlEg5sYl
	/Kv2P9Bx5Hgc+jBrjb3LhxDOkGgNrWmyfrmDu6Rewjh6NFN8zy007DKlrKH+2F3E2EDTdYVis6K
	dJtYoxXUM5wzUvW9WrQhnkhaL48p+7o9oHH+cKMfqDTRGjL8S9L/jXtfAZVdd1JTs/NYVoXx95C
	IibXnfixquv4/NeM0Om1DN4zhowYGhyPPjxCqmouUsNDRCRHWqGHZEZ8tg05erTbhxq+5vvWf0J
	o4LOKGBcmD0LLQHWk=
X-Received: by 2002:a05:6402:3643:b0:6d3:29dc:79e8 with SMTP id
 4fb4d7f45d1cf-6d329dc7b34mr9710830a12.41.1798483432696; Mon, 28 Dec 2026
 10:43:52 -0800 (PST)
X-Mailing-List: virtualization@lists.linux.dev
List-Id: <virtualization.lists.linux.dev>
List-Post: <mailto:virtualization@lists.linux.dev>
List-Help: <mailto:virtualization+help@lists.linux.dev>
List-Subscribe: <mailto:virtualization+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:virtualization+unsubscribe@lists.linux.dev>
List-Owner: <mailto:virtualization+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261222153907.3967572-1-shshitrit@nvidia.com>
 <20261222153907.3967572-3-shshitrit@nvidia.com> <20261226094329.1977541-1-stjepan.poljak@gmail.com>
 <BL0PR12MB55057372AEE9B0438AEE893BDA22A@BL0PR12MB5505.namprd12.prod.outlook.com>
In-Reply-To: <BL0PR12MB55057372AEE9B0438AEE893BDA22A@BL0PR12MB5505.namprd12.prod.outlook.com>
From: Stjepan Poljak <stjepan.poljak@gmail.com>
Date: Mon, 28 Dec 2026 19:43:41 +0100
X-Gm-Features: Aa3M54oBXium2jnqNODTCe-KbsWyb_t_5PXwsBlOPYCnDRItCF6M9FVyjnviZDY
Message-ID: <CAKVkeTzadoeoQg9qONs91_HNwwrnr__PyLZ33GGdOPXWaczKjw@mail.gmail.com>
Subject: RE: [PATCH net 2/2] virtio_pci: Access the admin virtqueue only under
 its lock
To: shshitrit@nvidia.com
Cc: mst@redhat.com, jasowang@redhat.com, xuanzhuo@linux.alibaba.com, 
	eperezma@redhat.com, virtualization@lists.linux.dev, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Reviewed-by: Stjepan Poljak <stjepan.poljak@gmail.com>


On Mon, Dec 28, 2026 at 1:03=E2=80=AFPM Shahar Shitrit <shshitrit@nvidia.co=
m> wrote:
>
> Hi Stjepan,
>
> Thank you for the review!
>
> I don=E2=80=99t think this comment is necessary at this point, since, as =
you noted, reset and resize do not apply to the admin virtqueue.
> Given that, feel free to post your reviewed-by.
>
> thanks,
> Shahar
>
> -----Original Message-----
> From: Stjepan Poljak <stjepan.poljak@gmail.com>
> Sent: Saturday, December 26, 2026 11:40 AM
> To: Shahar Shitrit <shshitrit@nvidia.com>
> Cc: Michael S. Tsirkin <mst@redhat.com>; Jason Wang <jasowang@redhat.com>=
; Xuan Zhuo <xuanzhuo@linux.alibaba.com>; Eugenio P=C3=A9rez <eperezma@redh=
at.com>; virtualization@lists.linux.dev; linux-kernel@vger.kernel.org
> Subject: Re: [PATCH net 2/2] virtio_pci: Access the admin virtqueue only =
under its lock
>
> Hi Shahar,
>
> I've taken a look at this patch series and after careful analysis, the lo=
cking and handling of admin_vq.info seem correct.
>
> I have only one observation: virtqueue_detach_unused_buf() is now called =
with admin_vq.lock, but other functions like virtqueue_reset() and virtqueu=
e_resize() reach it through virtqueue_disable_and_recycle() without admin_v=
q.lock.
>
> That is fine for now as these functions are not applicable to the admin v=
irtqueue. However, it's worth keeping in mind if someone later wants to add=
 admin virtqueue reset or resize support (e.g. for live migration or error =
recovery), especially as virtqueue reset and resize require synchronization=
 with other virtqueue operations themselves.
>
> I'll leave it up to you whether this should be left in form of a short co=
mment or some other documentation.
>
> Regards,
> Stjepan
