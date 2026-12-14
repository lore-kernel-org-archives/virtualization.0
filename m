Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797234280;
	b=xo1jpDw1YH1SNGO89rIYjw7/QWHupnRlcuAKEY4+Wpmn9CEAHu1YKNW3t27kyVLTitaT
	 6It1nOq5w3NUF1ck2+rJK0KFR7sQiltfMGPUb4D7yv18hzWPNcgcfPdBhR2SPaPD7lH2F
	 JAKSYYrag+VJ8I72mKJYux2pe8kjdqz3vDE7Mj1SOVeNFX14cjmz5IunW6aiSQ8/deRIs
	 piLGAHHUMdHnM7DpjkUlqxi6Ndu7lfE9pawfnMOQZ8jXbxq0M8kwRalJGyFQZKe2RZj68
	 /v53t4SO+wkV3ttsLk78hv4X8YT5cB5+O03xya9m/PGdnAMuZHDPNinfp2FYPMvjHaA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797234280;
	h=DMARC-Filter:DKIM-Signature:X-MC-Rep:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:MIME-Version:References:In-Reply-To:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:X-Mimecast-Spam-Score:
	 X-Mimecast-MFC-PROC-ID:X-Mimecast-Originator:Content-Type:
	 Content-Transfer-Encoding;
	bh=qx/7Tm/F7lzR/AhowmxLzIxKAcI9tZK2IgPG2irQHdg=;
	b=0goisW2mZblCuL1tu62iePfFgPR6SRizfWzjxR/P5em9N9dnQGAaV85GnLWkTeCIsMDX
	 JV3c+MMcdO2syFlpERDOCLWGb5LIe4djYP+6ey+bjo4BwaGGYQYALGFbFETOtD4iIPzbK
	 G/2JHPzFca66rTWdhUm7dahHhAk1Liy+63gRG1cbrAswJXycoBzZotju0ySaJ23Sba3F/
	 JaXkjwhLK4kQ7FNGg98+VRSzRBkq2ZKIyNqfroyGdfJBr+Fgttj898iZrsUE720e4TpH7
	 VRUSXVmxdAKPcb++qIu19KER0qwWR7peh8wXjtlB2JmgSuMHE6N5nxxCr6U9zpIyIlQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=IB9JEDrU;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CEBAE606A31D
	for <virtualization@lists.linux.dev>; Mon, 14 Dec 2026 07:44:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CEBAE606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=IB9JEDrU
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797234278;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=qx/7Tm/F7lzR/AhowmxLzIxKAcI9tZK2IgPG2irQHdg=;
	b=IB9JEDrUR4qNxzT/26FVNfaKz2/Mx8b/wNfpuKOjM9HqAJVYNrdb0ToMWt7dayQEa/Qak+
	eWBn8dZNFh4s3eNkloBS6wR9fOwzWUTOJvKiW6/A5O0preAnioC24RnGdZvTAxxiziFrfC
	87gkX8U3q+gKj9EO+20pnlDMWgWCOhk=
X-MC-Rep: binary re single
Received: from mail-yw1-f200.google.com (mail-yw1-f200.google.com
 [209.85.128.200]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-65-KXN_8A0oMGyN-KOzlJuN2Q-1; Mon, 14 Dec 2026 07:44:36 +0000
X-MC-Unique: KXN_8A0oMGyN-KOzlJuN2Q-1
X-Mimecast-MFC-AGG-ID: KXN_8A0oMGyN-KOzlJuN2Q_1797234276
Received: by mail-yw1-f200.google.com with SMTP id 00721157ae682-8b502255651so44493037b3.1
        for <virtualization@lists.linux.dev>; Sun, 13 Dec 2026 23:44:36 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797234276; x=1797839076;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qx/7Tm/F7lzR/AhowmxLzIxKAcI9tZK2IgPG2irQHdg=;
        b=HigJwgk46YLmoKnjDm1+F39qvnY7SfcqxHAr1GjKC0XC5o6FRmHyo4TOg4nRx3/EDa
         B/eR72c8r/XunuKBKJcTYgJK+LX2vvmIDca+ekXdQS4/k7aHresIdF2FsskIYs8MYjpL
         CNdmKnR+cAfMOaCBHwSuqPrcJlD5F96OBiXUQq9+qP874sw4CPRRiee+C0EQ22XtUU8I
         fFtg3qxKNVw2jZn0yJv5WWBPlet72m4XvOiXBrUIr2+WW2cjuOv7JlqaHuaXCAzfIjFg
         /4ZPM1Z764MavQbKpJ/FzS4TVk+45G4tgo01CmS8gSceuYM7XbHq1Mk4Cg/Gc/ptA4lJ
         rHSw==
X-Forwarded-Encrypted: i=1; AL+hErEEDHf04IqzTsBpvNfRwkC+nkns99zRPYisrvdWnQEwPhrlqSe9KU5PaGZVZF0HsqVAjniZbtGMQEVD+HDvvw==@lists.linux.dev
X-Gm-Message-State: AB4q+uHm3gy7lfsTRgUNK9ktpV0UVnhuUKY9uw4zKFSLzcNpcThorqDw
	bU3qO2RHYuOnHTQDQsM1oPV9zZ2w0O6mRoE92QjYfTX4PWVONfxFVf0sBS0bsME3yOGX1+lIx29
	t18DLQM2iNFRIz0AofBC/WJlww20Z/Hd5ERy8Ln6XE03qHaJeW6tHd3UM0R0Go0HQuv0OP1xHoy
	vO3R+zW6IztUS4YFkSxYWNm1/nY72/bQvOJevul+cqlu8=
X-Gm-Gg: AZFdTZcVsL/Jj8XfMhbIGxzYVpu9ueQcHYSXPUL1b3VGkbzZXafocxrwn6eBR/nn7AN
	I/1BWZZVx9IxDvIuqniRZ8EHmzEaSGShJImrCvNnploSUZywXHJRZ/59RF508LBHOT8NYmAWrkj
	LNZuqgxzIH4gZdbRREFZ6tkF37bNHJxNO+bblIwYUAvX/Me3twUc5FUSrOB5gMIYzEvQCaJzW69
	49wWAv/Xj/MjHXJ+v+3h1fOd91rkV4s5TEC0FshMWvhDa1bPxtuObKbUi0=
X-Received: by 2002:a05:690c:3481:b0:8b5:5e99:b04f with SMTP id 00721157ae682-8b7775d3634mr22172667b3.37.1797234276267;
        Sun, 13 Dec 2026 23:44:36 -0800 (PST)
X-Received: by 2002:a05:690c:3481:b0:8b5:5e99:b04f with SMTP id
 00721157ae682-8b7775d3634mr22172507b3.37.1797234275750; Sun, 13 Dec 2026
 23:44:35 -0800 (PST)
X-Mailing-List: virtualization@lists.linux.dev
List-Id: <virtualization.lists.linux.dev>
List-Post: <mailto:virtualization@lists.linux.dev>
List-Help: <mailto:virtualization+help@lists.linux.dev>
List-Subscribe: <mailto:virtualization+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:virtualization+unsubscribe@lists.linux.dev>
List-Owner: <mailto:virtualization+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <DM5PR20MB213465BE22E7311A0E6F8305D2512@DM5PR20MB2134.namprd20.prod.outlook.com>
In-Reply-To: <DM5PR20MB213465BE22E7311A0E6F8305D2512@DM5PR20MB2134.namprd20.prod.outlook.com>
From: Eugenio Perez Martin <eperezma@redhat.com>
Date: Mon, 14 Dec 2026 08:43:59 +0100
X-Gm-Features: Aa3M54oDeSWORePw8dCcKo8IOMYaT6nKEWYXRSG51dca1_sQ581GeDPqhkdV-Is
Message-ID: <CAJaqyWePjhbO7ASSyjXWEGbdKWCfO+cKzbbSvaDVR=KYcv3OGA@mail.gmail.com>
Subject: Re: [PATCH] vhost-vdpa: check DRIVER_OK before mutating vq state
To: lite luna <NicoleBarnes6102@outlook.com>
Cc: "mst@redhat.com" <mst@redhat.com>, "jasowangio@gmail.com" <jasowangio@gmail.com>, 
	"kvm@vger.kernel.org" <kvm@vger.kernel.org>, 
	"virtualization@lists.linux.dev" <virtualization@lists.linux.dev>, 
	"netdev@vger.kernel.org" <netdev@vger.kernel.org>, 
	"linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: VZOTLrTR1pGliPVsSq5zht2h1FnQXxPWphjtwy3YP2k_1797234276
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sun, Dec 13, 2026 at 5:41=E2=80=AFAM lite luna <NicoleBarnes6102@outlook=
.com> wrote:
>
> From: luna lite <nicolebarnes6102@outlook.com>
>
> vhost_vdpa_vring_ioctl() calls vhost_vring_ioctl() before checking
> whether VIRTIO_CONFIG_S_DRIVER_OK is set and v->suspended is false for
> VHOST_SET_VRING_ADDR and VHOST_SET_VRING_BASE.
>
> For VHOST_SET_VRING_ADDR, vhost_vring_ioctl() overwrites vq->desc,
> vq->avail, vq->used, vq->log_used, and vq->log_addr. It also resets
> the IOTLB metadata cache. For VHOST_SET_VRING_BASE, vhost_vring_ioctl()
> updates vq->last_avail_idx, vq->next_avail_head, and vq->avail_idx,
> along with vq->last_used_idx on packed rings. Returning -EINVAL
> afterward leaves vhost_virtqueue out of sync with the vDPA device.
>
> Check VIRTIO_CONFIG_S_DRIVER_OK and !v->suspended before calling
> vhost_vring_ioctl() so both ioctls fail with -EINVAL without changing
> vhost_virtqueue state. Remove the duplicate post-call checks.
>
> Assisted by Antigravity and Gemini for analysis and QEMU KASAN testing.
>
> Fixes: a09483c4065f ("vdpa: Block vq property changes in DRIVER_OK")
> Signed-off-by: luna lite <nicolebarnes6102@outlook.com>

Good catch!

Reviewed-by: Eugenio P=C3=A9rez <eperezma@redhat.com>

Thanks!

> ---
> Tested on RISC-V QEMU with KASAN and lockdep enabled using vdpasim_net
> for split rings and VDUSE for packed rings.
>
>  drivers/vhost/vdpa.c | 12 ++++++------
>  1 file changed, 6 insertions(+), 6 deletions(-)
>
> diff --git a/drivers/vhost/vdpa.c b/drivers/vhost/vdpa.c
> index c912ac40c..968a9d0f8 100644
> --- a/drivers/vhost/vdpa.c
> +++ b/drivers/vhost/vdpa.c
> @@ -748,6 +748,12 @@ static long vhost_vdpa_vring_ioctl(struct vhost_vdpa=
 *v, unsigned int cmd,
>                 if (copy_to_user(argp, &s, sizeof(s)))
>                         return -EFAULT;
>                 return 0;
> +       case VHOST_SET_VRING_ADDR:
> +       case VHOST_SET_VRING_BASE:
> +               if ((ops->get_status(vdpa) & VIRTIO_CONFIG_S_DRIVER_OK) &=
&
> +                   !v->suspended)
> +                       return -EINVAL;
> +               break;
>         case VHOST_GET_VRING_BASE:
>                 r =3D ops->get_vq_state(v->vdpa, idx, &vq_state);
>                 if (r)
> @@ -810,9 +816,6 @@ static long vhost_vdpa_vring_ioctl(struct vhost_vdpa =
*v, unsigned int cmd,
>
>         switch (cmd) {
>         case VHOST_SET_VRING_ADDR:
> -               if ((ops->get_status(vdpa) & VIRTIO_CONFIG_S_DRIVER_OK) &=
& !v->suspended)
> -                       return -EINVAL;
> -
>                 if (ops->set_vq_address(vdpa, idx,
>                                         (u64)(uintptr_t)vq->desc,
>                                         (u64)(uintptr_t)vq->avail,
> @@ -821,9 +824,6 @@ static long vhost_vdpa_vring_ioctl(struct vhost_vdpa =
*v, unsigned int cmd,
>                 break;
>
>         case VHOST_SET_VRING_BASE:
> -               if ((ops->get_status(vdpa) & VIRTIO_CONFIG_S_DRIVER_OK) &=
& !v->suspended)
> -                       return -EINVAL;
> -
>                 if (vhost_has_feature(vq, VIRTIO_F_RING_PACKED)) {
>                         vq_state.packed.last_avail_idx =3D vq->last_avail=
_idx & 0x7fff;
>                         vq_state.packed.last_avail_counter =3D !!(vq->las=
t_avail_idx & 0x8000);
>
> base-commit: 368c8aaaef5e76664339c54d364cd65e0a1970b0
>
