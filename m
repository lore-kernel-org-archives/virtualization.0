Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796199386;
	b=J3IC93gVcRGa0smPZd2simrs7M8dw5UFmeix/EPBJfspW9jRaMDpXPJHQtQlbaUnqmmh
	 AmeBajF9i+bCxl3rcbEaZUH3efyM6VjklChvCfi75RZmqjRrSOaxBlQjQaOXrQU4b8Yic
	 3AD0oK5cC4iqTebWGk9WrJR3P6tv2suGzYM4gOAulU0/UkKtQvMoMA7eohphx/A+i8Syh
	 qZQqn3ttEolpOxIwC6pmrlQd10MaZlQW/Nz0eO2yiZv9vBHY/O4iz2dgKTZj8wcMXDHLp
	 BgcQQvqW8qw8ZvdJWniBqzjzk6F3HE1hOy1wy73go4K84dT7lD155OXdshA8+FiEp3Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796199386;
	h=DMARC-Filter:DKIM-Signature:X-MC-Rep:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:MIME-Version:References:In-Reply-To:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:X-Mimecast-Spam-Score:
	 X-Mimecast-MFC-PROC-ID:X-Mimecast-Originator:Content-Type:
	 Content-Transfer-Encoding;
	bh=u2L+8RT+Z0ITQDuk0eDzr8LXBwfhKURwxaHys0K9F4I=;
	b=QLHS5y/e0uV1NvVn/L8l1NDd9pyLbB92qL5ejLDNxbyZRY/841FGvV5Ndp/LuNoxIuAG
	 sDrcfZ2J5jvWklGdflUYhWRZTn1y3L2wMFZzYdPkB6KNCGuLKi507lyr8mmqAAOPJaFe1
	 rKXCUWRxXdqcWZ0cdgRFihksP6nVAChuQwomtj67b1WdjBon3VwWwPrRM5X8xNYBQaebW
	 TsM4ogVObicjwGHd5D9GpG4HVzsXyMhXNhJ2A56Zplqf+fBC2yrHFtwAcW+Jj/Mek+kQH
	 aRTMAwD5Uq6QXGf26PT8bIdPlXr8HFOf6dYkIkpIJ50lmoUzB7b1SJ3F1Gn9a8R/wJA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=En2b3bl+;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B9D7F606A33B
	for <virtualization@lists.linux.dev>; Wed,  2 Dec 2026 08:16:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B9D7F606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=En2b3bl+
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796199384;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=u2L+8RT+Z0ITQDuk0eDzr8LXBwfhKURwxaHys0K9F4I=;
	b=En2b3bl+2e3IE29slxFCmVApv/PlFI2OEDyjdZj0DuBW59MFNMpHViMiV+hSj2vFH5yofy
	1BMm3PwVNen+M7m/4Ux0J4dLj3sBQN1ebe4LmdF2hcu0x9I7upIa1etVySjxvIIlW7Tn8i
	NS43jx/xcKG1su2W4aKQTvYnRnj4nPs=
X-MC-Rep: binary re single
Received: from mail-yx1-f69.google.com (mail-yx1-f69.google.com
 [74.125.224.69]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-352-CMac8vJNMcSvZynA-nWSJw-1; Wed, 2 Dec 2026 08:16:21 +0000
X-MC-Unique: CMac8vJNMcSvZynA-nWSJw-1
X-Mimecast-MFC-AGG-ID: CMac8vJNMcSvZynA-nWSJw_1796199381
Received: by mail-yx1-f69.google.com with SMTP id 956f58d0204a3-6768601940bso20344112d50.1
        for <virtualization@lists.linux.dev>; Wed, 02 Dec 2026 00:16:21 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796199380; x=1796804180;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=u2L+8RT+Z0ITQDuk0eDzr8LXBwfhKURwxaHys0K9F4I=;
        b=OBiZjEuwCrvu+YtWg7/kkrGlVxwwCVCgZ1df/8l0m5adDqFM50MFtVCb76w+sHrriw
         TTuFOr+gqezLBkMeXugIvca9FnAiK6nzfw/Re0kHf9rm3DGdqqEwutPY5EhXBlgBDd4P
         zKbN/UWHOSEh2sTAjDPoWoRnHmj7RwpUr5VgJdyTrabxV1WJvDLgo8kBbvfpkgo34Ge5
         u8CIES/vKiFLrkKsYe5/QdCO4MhgiBVDbMWEFvo4euhDLWw7Br7TifwVzkD1w6i5FBZX
         hOtiRlf1AcFak3/R2Yf1qm53TaCeXofNkL/XgTbVTRnn2cwgtk7cJHADBxIkNLeL86ht
         NcBw==
X-Forwarded-Encrypted: i=1; AL+hErGw9/UbITtcSuEgmbPBmeDW6eVGOlYUS4y/KPXgi3maaAwS+VztcyTo2WZSnU08Xix5Exg3zyNT1uD0EzMnjQ==@lists.linux.dev
X-Gm-Message-State: APuU4Z9vIrViNGNXR0f+Ho2kng1A54JKBXEaYrigiPFRcN2gdc2Rquzo
	6qswhM8jKF1PApqL0yieihaVVzgz5o9lR6Z3FUVHaiQ6gLB6MyFwiiEeToh0EHqx26vkC5zuqQg
	IQ0LXnYcUMYKIdm2gmqOwmq2XKBSuU+dmDkBEJ7Lcq4QC2+wb1tN5bQyDE1vrxk/T+kWMj/6h9R
	z5n4Sd0BcUaaW6XR205pRT81+HLQdKEI7IPXqE1+J8ATfYEucUQYM=
X-Gm-Gg: AZFdTZeA9EDbOUcEaAvmub8F/bgjasE09BcMOZ49TEm6YLMcTP9Vrs0+fODXfkBVZrV
	m2IoSjnbEZBoPfugHhiSr1JlHBa1/8ThksayEfkkMMvwY4eaQmhB1rtYDjgpc5R8sw2DkCbh8YK
	opZ0fkZsh2b91J6PxigsAJRduAtf8/tYs7Ka3f5iA108ABF+Z03LxA45Vt+cbbSULSslNTDqT4T
	Q8ve0YWWuc/dqRk9ZwoZkoyWqAaADZ7X1H3LSGCaYdyMmLUnzqtMBVNDxw=
X-Received: by 2002:a05:690e:d5a:b0:67d:bcde:a161 with SMTP id 956f58d0204a3-67df4407a4fmr12279889d50.16.1796199380333;
        Wed, 02 Dec 2026 00:16:20 -0800 (PST)
X-Received: by 2002:a05:690e:d5a:b0:67d:bcde:a161 with SMTP id
 956f58d0204a3-67df4407a4fmr12279882d50.16.1796199379745; Wed, 02 Dec 2026
 00:16:19 -0800 (PST)
X-Mailing-List: virtualization@lists.linux.dev
List-Id: <virtualization.lists.linux.dev>
List-Post: <mailto:virtualization@lists.linux.dev>
List-Help: <mailto:virtualization+help@lists.linux.dev>
List-Subscribe: <mailto:virtualization+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:virtualization+unsubscribe@lists.linux.dev>
List-Owner: <mailto:virtualization+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <66327153423e98bd10778bac1f29c26ba633e02a.1796163071.git.mst@redhat.com>
In-Reply-To: <66327153423e98bd10778bac1f29c26ba633e02a.1796163071.git.mst@redhat.com>
From: Eugenio Perez Martin <eperezma@redhat.com>
Date: Wed, 2 Dec 2026 09:15:43 +0100
X-Gm-Features: Aa3M54odycDvkOWTZ7RJ_Fntoov0bkonKFVNZdjFCEsvn5GiqpDNAhiAUaA2-TM
Message-ID: <CAJaqyWd2ZaZAie1-=-CFc0_L2LTehKvgV=cMA3cq9KiJ9qxxsQ@mail.gmail.com>
Subject: Re: [PATCH] vhost: reject used ring batches larger than the ring
To: "Michael S. Tsirkin" <mst@redhat.com>
Cc: linux-kernel@vger.kernel.org, stable@vger.kernel.org, 
	Seohyeon Maeng <bioloidgp@gmail.com>, minki@morningstarsec.dev, YanXin Li <fadouse@pm.me>, 
	Jason Wang <jasowangio@gmail.com>, "David S. Miller" <davem@davemloft.net>, 
	Linfeng Sun <linfeng.sun.dev@gmail.com>, kvm@vger.kernel.org, 
	virtualization@lists.linux.dev, netdev@vger.kernel.org
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: hb5ojxkFOpr0CbNNUBZ_I7-9gs0Msf3y4cKH9Nq-tlg_1796199381
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 1, 2026 at 11:19=E2=80=AFPM Michael S. Tsirkin <mst@redhat.com>=
 wrote:
>
> A compliant driver never has more than vq->num buffers in flight at
> once, so a batch accumulated before used->idx advances never exceeds
> vq->num.
>
> Reject used count > vq->num in
> vhost_add_used_n()/vhost_add_used_n_in_order().
>
> Cc: stable@vger.kernel.org
> Reported-by: Seohyeon Maeng <bioloidgp@gmail.com>
> Reported-by: minki@morningstarsec.dev
> Reported-by: YanXin Li <fadouse@pm.me>
> Fixes: e2b3b35eb989 ("vhost_net: batch used ring update in rx")
> Fixes: 4afb52c2af44 ("vhost_net: batch update used ring for datacopy TX")
> Fixes: bfcde6b64769 ("vhost: fix dirty logging for in-order used ring ent=
ries")
> Cc: Jason Wang <jasowangio@gmail.com>
> Cc: Eugenio P=C3=A9rez <eperezma@redhat.com>
> Signed-off-by: Michael S. Tsirkin <mst@redhat.com>
> ---
>  drivers/vhost/vhost.c | 12 ++++++++++++
>  1 file changed, 12 insertions(+)
>
> diff --git a/drivers/vhost/vhost.c b/drivers/vhost/vhost.c
> index d1831f4e09981..a00151932e4e5 100644
> --- a/drivers/vhost/vhost.c
> +++ b/drivers/vhost/vhost.c
> @@ -3181,6 +3181,7 @@ static int vhost_add_used_n_in_order(struct vhost_v=
irtqueue *vq,
>  {
>         vring_used_elem_t __user *used;
>         u16 old, new =3D vq->last_used_idx;
> +       unsigned int total =3D 0;
>         int start, i;
>
>         if (!nheads)
> @@ -3189,6 +3190,12 @@ static int vhost_add_used_n_in_order(struct vhost_=
virtqueue *vq,
>         start =3D vq->last_used_idx & (vq->num - 1);
>
>         for (i =3D 0; i < count; i++) {
> +               total +=3D nheads[i];
> +               if (unlikely(total > vq->num)) {
> +                       vq_err(vq, "Added %u > %u used heads\n",
> +                              total, vq->num);
> +                       return -EINVAL;
> +               }

Putting the check here returns -EINVAL, but some buffers have
effectively been sent if the for loop ran any iterations. But the
caller cannot know how many buffers have been sent. Perhaps the check
should occur before the for loop, ensuring an all-or-nothing
operation?

The caller is already broken if it performs this operation so this is
a little nitpick, but recovery is easier that way.


>                 if (vhost_put_used(vq, &heads[i], start, 1)) {
>                         vq_err(vq, "Failed to write used");
>                         return -EFAULT;
> @@ -3245,6 +3252,11 @@ int vhost_add_used_n(struct vhost_virtqueue *vq, s=
truct vring_used_elem *heads,
>         bool in_order =3D vhost_has_feature(vq, VIRTIO_F_IN_ORDER);
>         int r;
>
> +       if (unlikely(count > vq->num)) {
> +               vq_err(vq, "Added %u > %u used entries\n", count, vq->num=
);
> +               return -EINVAL;
> +       }
> +
>         if (!in_order || !nheads)
>                 r =3D vhost_add_used_n_ooo(vq, heads, count);
>         else
> --
> MST
>
