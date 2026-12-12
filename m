Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.172
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797045830;
	b=mlY7VNP6mth/p4CNf9ByvPSYCO0YYJ2M9FftH2LnjjT0f2+glDPgqFYI2iV/TiXSgt9i
	 YbBYPadvm4UyeDShlLCJXEOzYc0SdfxUrX29ko0thV9QMvLjX2GG1k4lV3PMxqt4oQa7Z
	 2PJw+x4AunISAIUf8F6XtuLH0B5S+rvaURPP855Oh6liiTlVVwVrE4qpyrTW7ACjs8BTd
	 1s7f7jFQpeTqS5oVGvZ9dWr+q/lT1eowT50u3rhn2v9iyQC/nAGq6G79cq83o0NLYpmyd
	 w9qHfqok59iSngcWclXHAFJ4CeG8lK1fnuPLIOJhz4WNadqpNMoaNESpXmPhmt4V1hA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797045830;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=yL/J8E9XZgHXI2sifr6b8kEZJoq0c8FZtbUdtAE8oBc=;
	b=Qdt8koTGPrTNC4avUdDz4mBQSz3LxKJeeHbilBrmfdJhXKVMHQ4nyYD6D2KT1ajuWXE6
	 aqst63GQkmMP5Qtb0PjQL2UEeOrQeOc3xw/8KDkhnZNXyfY9F6NvX8pnLFcipQoOAYc/7
	 20ggSOTDlMBMhkVndkpFIg3HgIsTqhGDEeBmsR+qkgtwQKPCdjKVWUOyqtFClhiDexQS0
	 GgbRbD4nrC7X6nSQ4VE3v1rvODTHXQm1yLpz0nRxzDQe+raYz1DzhA8fpIoObwYjgIURk
	 b6RqcvtoAtg72CvwImJm7H9osJxm53nmCMgFSr/gZiXMh+qxwDw5s0eid3osC7pj/pg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WhLG7k5X;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.172
Received: from mail-yw1-f172.google.com (mail-yw1-f172.google.com [209.85.128.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 37832606A31D
	for <virtualization@lists.linux.dev>; Sat, 12 Dec 2026 03:23:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 37832606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WhLG7k5X
Received: by mail-yw1-f172.google.com with SMTP id 00721157ae682-8b51871c5c4so9623667b3.1
        for <virtualization@lists.linux.dev>; Fri, 11 Dec 2026 19:23:50 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797045829; cv=none;
        d=google.com; s=arc-20260327;
        b=YDG/WkaqGaHK+zaGDFErmG9ni/bjirw0PxRbz6RaA3nL6q1cIB154TH72yoe0CFboe
         YHF0F9qBW7B7TmUeJN73wk8bw8m93TrOvGJqkQnA5UeK91sfVlduFcaXWkm08CtbgmHZ
         fNpkpOHe5gzBc0ow+pS2XIrWfjeAm3MUUMzhc0XWq6Y/w1OaQfE8/E1mt2sy5YWMeaZC
         KyIGXfLRibd5JEVGj37PRUJ5w7pRaaf39Qeu9RLPTNH6/Aff6rw83gWHSMcV88GhvvwU
         ZOSAR+QPquBaEntrndZvOfgXTiNuoRoIt7z55cXF87KzxQNXf4Fh/hDMt0Mk096EUDyR
         Tlng==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=yL/J8E9XZgHXI2sifr6b8kEZJoq0c8FZtbUdtAE8oBc=;
        fh=D0MtjjY3ekpyQ+gDh+k6xhb3i49QxOEl+iS/bbUaK2I=;
        b=mSr3sTm1gFOFdkjBY0oePg0rrchAx8W2nbxdPwqysmGO2LCjwtxkVZG47kQa2E5eOY
         sD5Yd27HqJZBaay0nuyuo1KpmwpzKLT96NguecMwdWRHJ87W9rwydWqkGmdnPKO/faWG
         cHu/VcVwch9+RjeqYtBy/XHjlS1Zc7v6aWC2SAGxcl5D0jKPJiilQIdfBuqCDtrD9so6
         Dha2tsR/mftCincATngTvh3N5pcNc9oK8Fax9Lt/uLYTdF9O1heG2sPminXge6mEfnSY
         3zKiE0Kac7hsxFzWGdW/BHkeeOx3l4J62PCyabdR0m0cjQpfOBgUuB40Wkmsw6xRTBWd
         hH/A==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797045829; x=1797650629; darn=lists.linux.dev;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=yL/J8E9XZgHXI2sifr6b8kEZJoq0c8FZtbUdtAE8oBc=;
        b=WhLG7k5XaVzCxM7o9Zl+YaRj7rjeniCgCpRb03i9SVK0DrdEexWQZOaxTxbUWIeDpr
         ND6x5d8qkX5z01aaYcAf3j+T7gMKKgG4ZlzavppBx6k5qJm7CQIHdB+RPg0VNiftP75l
         nGpuIPjprr4+w0cx7WvJcN0f2yRZ+C992uky2vFzhDhEXhH9GPOG0cw0obe8oX5iXYpn
         lSAajpRgr2XAZGZ/ikJLw6QmoEduPGuODhWG1xbyD/Yyibenb4sO3FwWRkPZIu7JSyfR
         3vJOKmQWO40hL45m52M2cnbP+wKD8Msx7YAc28mNBvsKunAf8oYcH3iklK/LREBDGQ14
         nj0A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797045829; x=1797650629;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=yL/J8E9XZgHXI2sifr6b8kEZJoq0c8FZtbUdtAE8oBc=;
        b=csBwnLd66BS3Yec5UJ1TcshmpF54cOFQqW8bNifxxH6C7XhCFS810d4TtOvjjYnUrx
         dJXbE4USrCLjxw/q9n0KS5WLkV2stfDA7YI1zOgajjXWyydMPlVmdMfBKIBU6EjEtI+B
         ADfy6jw2l229yof19cPyWY6kVZfYYi7EO6sU1Ijz9hAMclguH4GYACOm/qKwJ74zNiAL
         sxlZww1DjdON09wb4fI6TplEcpCAR5kNr/8rWmln0DIzmRdhKiATrIHw9JiqRvd3zXlm
         e8bjuDYgTvy+fBd5E5fXySzoxn76vYhFIJb1e2hcNYV8+18WqP1GX/Dq1AKMuv0P5GAI
         xlwA==
X-Forwarded-Encrypted: i=1; AL+hErE40GTeAo1DAmUJ2uNzCqrlylgQynCgLDmhutsyzp/TKutXywfg0bYMosZCHZwgeAuYjPIafVdDf1giNX/tQA==@lists.linux.dev
X-Gm-Message-State: AB4q+uE4bgd/FQnIURTZgnqKAj6/0uWBFMbCw/12UekM/hRf63gpjbAl
	RHG8v21PmP09+tQsD0+A4yXJGCoVaT3fLr+SjrweyoGMVbENWKVkFLY56Pk44sd/CLd8qdkjfAR
	88Yc26vwsVJ1xhzsYRMimDd/1bCbCUNM=
X-Gm-Gg: AZFdTZcYg1WkCdnytD4Pg8AYUu41exAvXh+ppMXSdikDch9emzs2MCDEZsC36HFvKW7
	rvvm0tEzjGRzGTPj7/ZqhYnFN8yEsGY8MltTYyhd0abTa+n7zpy8VpfxAMpwWNL3khmbYUClhuI
	54qHlT3Xdxc2iG+PNZTzEKxmxtEH/fqa5h3CzxfmxeIAA6gke6IGjTX/5OsBWUDoJyOE/suEg9r
	zYBgYjBORol1O0rv5otdYxNtEF+qcc12BKKcDgzn9q/IOng6Brc64TTD8MqKofevjp2BdYaFYfb
	+G0hmoi94wbOaTy56edgk4VGmU+B+V5buYnuJYscvxCiTyVk8pHW+13Rd5EV5Is2e3bqL4v9hTk
	lIa1fahU9S3Wa+O7BDtAYW48sTc52uImcM+fWrdN75Zl5LZgMY2kzX7rLRN7aJs1uxEgqITWmHz
	p5FForw6bFIVpILPJss2SaLS4=
X-Received: by 2002:a05:690c:6989:b0:8b7:5eb5:9f72 with SMTP id
 00721157ae682-8b76fd1c732mr4442627b3.22.1797045829208; Fri, 11 Dec 2026
 19:23:49 -0800 (PST)
X-Mailing-List: virtualization@lists.linux.dev
List-Id: <virtualization.lists.linux.dev>
List-Post: <mailto:virtualization@lists.linux.dev>
List-Help: <mailto:virtualization+help@lists.linux.dev>
List-Subscribe: <mailto:virtualization+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:virtualization+unsubscribe@lists.linux.dev>
List-Owner: <mailto:virtualization+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261211-vsock-l2-v1-1-762f8b038216@gmail.com> <axyPnjL3LdXPtPBz@devvm29614.prn0.facebook.com>
In-Reply-To: <axyPnjL3LdXPtPBz@devvm29614.prn0.facebook.com>
From: JonathanBT <thamrinjonathan@gmail.com>
Date: Sat, 12 Dec 2026 10:23:38 +0700
X-Gm-Features: Aa3M54rffMuHiAcIGCVFomJfvbeoY1wEh_bB-4cmbFXmjrcz-t_JLQRCHFumAQw
Message-ID: <CANdk078iLKjd6tbmRhiv1omuoPRWTWqCRuaPmjQRXLsnuMnpRA@mail.gmail.com>
Subject: =?UTF-8?Q?Re=3A_=5BPATCH_net=5D_vsock=2Fvirtio=3A_account_TX_skbs_to_the?=
	=?UTF-8?Q?_sender=E2=80=99s_memcg?=
To: Bobby Eshleman <bobbyeshleman@meta.com>
Cc: Stefan Hajnoczi <stefanha@redhat.com>, Stefano Garzarella <sgarzare@redhat.com>, 
	"Michael S. Tsirkin" <mst@redhat.com>, Jason Wang <jasowangio@gmail.com>, 
	=?UTF-8?Q?Eugenio_P=C3=A9rez?= <eperezma@redhat.com>, 
	Xuan Zhuo <xuanzhuo@linux.alibaba.com>, "David S. Miller" <davem@davemloft.net>, 
	Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>, virtualization@lists.linux.dev, 
	kvm@vger.kernel.org, netdev@vger.kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Bobby,

Thanks for looking into this. vhost_vsock_alloc_skb() has the same
problem, and I've confirmed the queued skbs aren't charged to any memcg
on that path either.

It turned out to be a small change. Allocating with GFP_KERNEL_ACCOUNT
charges them to the vhost device owner's memcg (normally the VMM),
since the allocation runs in the vhost worker. Charging the receiving
socket's memcg instead would be the bigger change, so I'd leave that as
future work.

I'll send a v2 as a two-patch series with the vhost change as 2/2.

Thanks,
Jonathan


On Sat, 12 Dec 2026 at 07:04, Bobby Eshleman <bobbyeshleman@meta.com> wrote:
>
> On Fri, Dec 11, 2026 at 04:58:24PM +0700, Jonathan Bastari Thamrin via B4 Relay wrote:
> > From: Jonathan Bastari Thamrin <thamrinjonathan@gmail.com>
> >
> > virtio_transport_alloc_skb() allocates every packet with GFP_KERNEL, so
> > the memory is not accounted to any memory cgroup. A socket's receive
> > buffer can be raised to VIRTIO_VSOCK_MAX_BUF_SIZE (4 GiB - 1) with
> > SO_VM_SOCKETS_BUFFER_SIZE, which needs no privilege, and the sender can
> > keep sending until the buffer is full. If the receiver never reads, the
> > queued skbs stay in kernel memory which the sender's cgroup never sees,
> > so an unprivileged task can hold far more memory than its memory.max
> > allows.
> >
> > Allocate using GFP_KERNEL_ACCOUNT instead, so the memory is accounted to
> > the sending task's cgroup and limited by it, as AF_UNIX and pipe buffers
> > already do. This fix doesn't add a cap so a task without a memcg limit
> > could still queue up to the buffer size per direction.
> >
> > This issue was found with the help of Claude Code and confirmed with a
> > reproducer.
> >
> > Fixes: 06a8fc78367d ("VSOCK: Introduce virtio_vsock_common.ko")
> > Cc: stable@vger.kernel.org
> > Signed-off-by: Jonathan Bastari Thamrin <thamrinjonathan@gmail.com>
> > ---
> > This was found with the help of Claude Code while reviewing the vsock
> > buffer size and credit handling, and confirmed with a reproducer on
> > v6.12.121 (KASAN build). The code is unchanged in current net.
> >
> > Testing on net (7da4f133091d) and v6.12.121 with this patch:
> > - the reproducer is now stopped by the memcg OOM killer at memory.max,
> >   and memory.current follows the queued data
> > - tools/testing/vsock/vsock_test over loopback: 44/44 on net (test 33
> >   only prints a G2H transport notice) and 26/26 on v6.12.121, where all
> >   26 also pass without the patch
> > - checkpatch.pl --strict and a W=1 build are clean
> >
> > A reproducer is available. I am sending it to the vsock maintainers
> > privately.
> >
> > Not covered: skbs allocated by the vhost worker for guest to host
> > traffic, which take a different path.
> >
> > An alternative fix would be to cap SO_VM_SOCKETS_BUFFER_SIZE and
> > SO_VM_SOCKETS_BUFFER_MAX_SIZE for callers without CAP_NET_ADMIN. That
> > could break users who raise vsock buffers for throughput, so I went
> > with accounting, but I can switch if you prefer the cap.
> > ---
> >  net/vmw_vsock/virtio_transport_common.c | 2 +-
> >  1 file changed, 1 insertion(+), 1 deletion(-)
> >
> > diff --git a/net/vmw_vsock/virtio_transport_common.c b/net/vmw_vsock/virtio_transport_common.c
> > index 1e762a480df49..ab90046a038c7 100644
> > --- a/net/vmw_vsock/virtio_transport_common.c
> > +++ b/net/vmw_vsock/virtio_transport_common.c
> > @@ -227,7 +227,7 @@ static struct sk_buff *virtio_transport_alloc_skb(struct virtio_vsock_pkt_info *
> >       if (!zcopy)
> >               skb_len += payload_len;
> >
> > -     skb = virtio_vsock_alloc_skb(skb_len, GFP_KERNEL);
> > +     skb = virtio_vsock_alloc_skb(skb_len, GFP_KERNEL_ACCOUNT);
> >       if (!skb)
> >               return NULL;
> >
> >
> > ---
> > base-commit: 7da4f133091d83bfe59d83ba2f82a313e3713bfd
> > change-id: 20261211-vsock-l2-c062f141cc3e
> >
> > Best regards,
> > --
> > Jonathan Bastari Thamrin <thamrinjonathan@gmail.com>
>
> Makes sense to me... but I wonder if it is totally complete.
>
> If I understand correctly, this changes at least any skbs outgoing from
> the socket to be charged to the socket user's memcg. It looks like
> received skbs are not though (e.g., vhost_vsock_alloc_skb())?
>
> If that opens a can of worms, maybe it can be future work. This patch
> looks like a reasonable stop gap to the loopback issue.
>
> Best,
> Bobby
