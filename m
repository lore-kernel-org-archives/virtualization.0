Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.47
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797270042;
	b=Uk9FlY4BBstZckXnnfG4e3Sd/IRA1PJVhn6zJI4mZTZwYgAsFefMCu7u1HNucAmpEW/5
	 FiKuwjmvQSxQstfkN019HyUJ6PvCNVJQVGhV1kmZmlWg7eWcz5N0dCq0sFkrDoCJOY+Mg
	 bXjHQ+qXZKdN2CVjYQlWdHR8OVmbs3LYQK7u9kRxcUimUXO8gGW/XHSQQpy45IOIguHAk
	 WuhLVfl04gK07SiIqIwUzzjgcsPmOM2N8yt/kGhsYeLc6MTX5Lk8ahi5q8l1D820ABTXU
	 xDS4ygtde55+g0BJOm0rsFtgMoe2f0fzOdR0KvBbbJl/I7OpiJb3qIwA27vqt2PZfrw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797270042;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=DdQuDG6UXm8JsE6tvBgLLkIpd0XXKKwCepWLUTGI6IE=;
	b=CL9tqGv+ehjb2SlHP2cuC6ony/GJtLGCIwixtpS+yOln6sjIt9v2kmVyFcIhj2zZe6EC
	 O3TStlKEP2I6dtSg24VsaNLJho8EqYmVaG5jhvuM4wYjIaZf5zmhqw877TAw2L1wIqKxm
	 IT5qEm5FbXcUL2UN1jQdhtHTjULJsVlQBK3FcA0U5ADKKVKFHB7g8Bgse6Pez/AE+8yM1
	 73a+c/mInKtCsEJmemijEZB7MLvUgi1QKe1GsdXwH4xBdzk/4HqGuEoiPKuUXFGeyqNiA
	 i1DjN1o6WTVLJkX9RzbdXLcVgBDVAgBPKYOLew2qalFtBY4w9aQuyV6DY4s6RN4WkTA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=P+Yji3nG;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.47
Received: from mail-oa1-f47.google.com (mail-oa1-f47.google.com [209.85.160.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0167B606A327
	for <virtualization@lists.linux.dev>; Mon, 14 Dec 2026 17:40:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0167B606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=P+Yji3nG
Received: by mail-oa1-f47.google.com with SMTP id 586e51a60fabf-4911df1e196so1919903fac.1
        for <virtualization@lists.linux.dev>; Mon, 14 Dec 2026 09:40:41 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797270041; cv=none;
        d=google.com; s=arc-20260327;
        b=suLLpOCygx89U7AF9aH1j3YTkSmlhKCImzoRnlYYLJ+WRfOEER/+EdNJcLsgWXxzpW
         y3ij7UP6kdqe/PqXNPp/3VtOlVr6vHVlZdEv/11/DzfPYa5plGovdX2dUSTnOxBVN3Br
         8Yx2SY0O1iIWhkzEqVfuHPb/GAngWoEMwlPHy9LOh8gMtBLlh7geSRajSgbN1bWr77fk
         7vhKLNZLf/t0DonvPWPZjVnqVnkD9XrLB/4lamR5ZEYOMuVUUrb+1W3bzGHvxoho43as
         D2WcBXdJCZGd2z65KXuVJrHUFPqZHGgKsSl8k67dOycDsArZSGGgumjSfiJwpDR2PgM6
         lFeA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=DdQuDG6UXm8JsE6tvBgLLkIpd0XXKKwCepWLUTGI6IE=;
        fh=fruPMFKTe7hixWx2QYQPLDcnVKCMUGohPrX1ZI36aPE=;
        b=PWKk4sUYTff41Zr4qkC6IaDifPJ0sTOTSXbpO5KZP6f4ls06VVj0x33R3Lji8fvDqx
         o9Bth0bk3g2rujQNmnreRVepLOqpHVPsw7l/xzW6HT9RoGFJ/vgOz4qKVUsWaFTNfxyW
         Wh7UvKOzywwWzpgUsPC0uTYsEdlwk7+Rpf0YsG8RiPdBFEttQIS58TwSs6QMn8u4xsMp
         eKT/ZqZPIoLusne70oxghFLURrW+UtcmOm5nJz5ioTD4xiUqkF0ulrLfhhlORUO+8eUF
         ihNgOrWNBtpwpdUiDVWZAaLbsQTBbY/n0cnqQYjgIxHXM8sw8e32oN1y4MmV6CNFVZs7
         WSVg==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797270041; x=1797874841; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=DdQuDG6UXm8JsE6tvBgLLkIpd0XXKKwCepWLUTGI6IE=;
        b=P+Yji3nGebIlzR0ZCvNFYqjeNLQmOWgZ1ag4Q7bA9QDfgH5/TOTIdBn1/UqLvJtxV1
         gw89NR++HVKGtFYbSzoiwAYWkK81z0HV8MIrzpNNGZ/G/eFwdyJnb64yAn4LDaoG31r4
         JaguH7HjBOTAFBaHHmwAsPcbyXTCSd8hqZh+TYhIwgpw2nA9WDkBp5yN8fMlQXlW1oOJ
         a85EEO7c+2BX+HtUEW71FPy0G5gb3Ucfa8NvLb4ZNQtu6LFwxkVx80X8CD0NnSI7ykKJ
         EU1zVgBkH/+7zN8x6E2vhoXrLEePAYWihCyQ2yD8Bxu/BVB04HXGvgQn6QZ+QO50uMyO
         rKFA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797270041; x=1797874841;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=DdQuDG6UXm8JsE6tvBgLLkIpd0XXKKwCepWLUTGI6IE=;
        b=Cmuv9a31lQhN90Z2poqT1h7aG8B7CkFNNgmNVbs61u6r7275VEiVYul8UdoDI6SfHv
         FcQKMeTATsS5wUjZnEByPEIjCcf2ByWDscRqQfGyxW0mFU+NTHeEMdkoacQxgxKBQWOI
         guF99XYkVe9MFQ+r3InlMek+2RNg37tkHAW5Z5MAMLFWjcaW066cIiNgsrI7tri2QlhB
         v1t0bq9GJKldUWDThPftpjoc/vc8WNKBrbMjBl9REzY8o+l3AjiIaJUBH5WwbWgpPnlL
         O/RQm5JN6HBbJFbukYmiQVxk/j9xFL2XpE/gJSO+iSYMocMsaug7lFlmZQn3PcpRbjVC
         aMDQ==
X-Forwarded-Encrypted: i=1; AL+hErGSLHuR02etZM1x61ex8pVZ8RqfE58uP6KYJNA7+lgyVMyNC/z6GaV3qQOnxglETHQijQ2edbOj4pGkOSXh4w==@lists.linux.dev
X-Gm-Message-State: AB4q+uGjxsLhv6zE2npQoT0HehV0woqIJhTZ5rW3x7ZnY7Cytgr4AYtL
	q1NB0dWLbfl31VpU/wpYCB3GSR5tBAjeiTpEZZB0zNIAy9NVL+5m1UYOn2DFDyO+JWWwdwDdkPr
	Y3jpLgVD58TpgtrhA/PpPN3iENRyh4Hv5EbQY0bYIFg==
X-Gm-Gg: AZFdTZerXwsvGnDFkiyF+CjOwuTFuH5FZFSYyriZEcdEDThl/6/Z44l0DV6W/3vuStB
	z59+rdEFJhmpc1PzTPKSlTt58FZ7i2k9yTAd+cQh8oYhgy4WlYyou9a3oK19OcaytM1IFOkqdQr
	J+zLEbuOrD/5tae4ZISM5RKmrcFYKyD+fn7kVp+3GG92uKBFQp6xPSELCxe2BBk9X/Y0HH48qH4
	flJUre8DRxuvIPwBABM9mmR6ilKkBfUCDud0NrH9UQ7nF5yeFD2GzCHyYXP1WcxWiaGlgNN3nm9
	rq8sgssSBldz0A/ZQhgGXbA47wD6it0PCaUMKBaIstHKZ+9xbAuilKoW1DgCKXn+Jb5b9Gu2p27
	2xboyYwsh5Noi4iUsMKS7BRKDC4gveMA3fmM73QmHhYF6pY0Rbt6pglUl2dTsNbOmQrsvo79S+I
	+CVY8CNuAPDvzGbSdXufOJJf/PGTDWWwln+3cbNjAx4KmalQV+TiRKj0qRSJh5JBLKcEecr0zsR
	PQ=
X-Received: by 2002:a05:6870:506c:b0:4a7:2473:8688 with SMTP id
 586e51a60fabf-4feee081d2amr6046848fac.5.1797270040815; Mon, 14 Dec 2026
 09:40:40 -0800 (PST)
X-Mailing-List: virtualization@lists.linux.dev
List-Id: <virtualization.lists.linux.dev>
List-Post: <mailto:virtualization@lists.linux.dev>
List-Help: <mailto:virtualization+help@lists.linux.dev>
List-Subscribe: <mailto:virtualization+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:virtualization+unsubscribe@lists.linux.dev>
List-Owner: <mailto:virtualization+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261214165241.150150-1-megia.oscar@gmail.com> <20261214165241.150150-2-megia.oscar@gmail.com>
In-Reply-To: <20261214165241.150150-2-megia.oscar@gmail.com>
From: Luke50 <k.kahurani@gmail.com>
Date: Mon, 14 Dec 2026 20:40:23 +0300
X-Gm-Features: Aa3M54pge1w6tO4It9pYucEudIPlVCJVQROSfcEGficxKDrDjYy6ZAR1I0Q2Q8A
Message-ID: <CAAZOf252=2c6raLveVyn_aZ9g0gYzOrA_NNS2BiR68irxZ0tJw@mail.gmail.com>
Subject: Re: [PATCH 1/1] drm/qxl: ping the host from a delayed work while
 release fences are pending
To: =?UTF-8?B?w5NzY2FyIE1lZ8OtYSBMw7NwZXo=?= <megia.oscar@gmail.com>
Cc: Dave Airlie <airlied@redhat.com>, Gerd Hoffmann <kraxel@redhat.com>, 
	virtualization@lists.linux.dev, spice-devel@lists.freedesktop.org, 
	linux-kernel-mentees@lists.linux.dev, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Alright guys, I hope you're witnessing this with your own TWO eyes.

Gemini (from Google) is actively trying to fraudulently identify as Claude.


On Mon, Dec 14, 2026 at 7:55=E2=80=AFPM =C3=93scar Meg=C3=ADa L=C3=B3pez <m=
egia.oscar@gmail.com> wrote:
>
> QXL is a paravirtual display device: the guest queues drawing commands an=
d
> waits on "release" records (dma_fences) that the host ticks when the work
> is done.  The host drains the rings only while a display client is
> attached; on an unattended VM it stops processing commands, the releases
> are never completed and every wait on them eventually times out:
>
>   [TTM] Buffer eviction failed
>
> Heavy console/X output fills video memory and keeps the guest waiting on
> those releases, freezing the display; at shutdown the same wait has no
> timeout and hangs systemd in D state.
>
> Since commit 5a838e5d5825 ("drm/qxl: simplify qxl_fence_wait") the only
> kick the host gets is a single QXL_IO_NOTIFY_OOM issued when a waiter
> first enters qxl_fence_wait(), and it is never re-issued because no
> release ever completes to wake the wait queue.
>
> Do what other dma_fence implementations do: have a fallback timer that is
> started as soon as the fence is created and, when it expires, pings the
> host periodically.  A per-device delayed work is armed when a release
> fence is created; every time it expires with releases still outstanding i=
t
> notifies the host (QXL_IO_NOTIFY_OOM) and queues garbage collection --
> with flush=3Dfalse, exactly like the interrupt handler, so it cannot
> deadlock against the console owner and the worker pool (CVE-2024-36944)
> -- and rearms itself.  Once all releases complete, the work stops on its
> own.
>
> The work runs on a small dedicated ordered workqueue: system_wq is
> deprecated for driver use in recent kernels ("work func ... enqueued on
> deprecated workqueue"), and the ping must keep firing on schedule even
> when the system workqueues are saturated -- a stuck console must not
> starve the very mechanism that unstucks it.  If the allocation fails we
> fall back to system_dfl_wq.
>
> Also move the one-shot qxl_io_notify_oom() out of the wait_event
> condition: the condition is evaluated under the release_event waitqueue
> spinlock, and doing an outb there means a stalled host wedges that lock
> and with it every qxl_fence_wait() waiter.  The periodic ping lives in
> the delayed work; qxl_fence_wait() semantics are otherwise unchanged
> (including MAX_SCHEDULE_TIMEOUT waits).
>
> Fixes: 5a838e5d5825 ("drm/qxl: simplify qxl_fence_wait")
> Cc: stable@vger.kernel.org
> Signed-off-by: =C3=93scar Meg=C3=ADa L=C3=B3pez <megia.oscar@gmail.com>
> ---
>  drivers/gpu/drm/qxl/qxl_drv.c     |  2 +
>  drivers/gpu/drm/qxl/qxl_drv.h     |  4 ++
>  drivers/gpu/drm/qxl/qxl_kms.c     |  6 +++
>  drivers/gpu/drm/qxl/qxl_release.c | 61 +++++++++++++++++++++++++++++--
>  4 files changed, 70 insertions(+), 3 deletions(-)
>
> diff --git a/drivers/gpu/drm/qxl/qxl_drv.c b/drivers/gpu/drm/qxl/qxl_drv.=
c
> index 97df9d3d6957..f1df6ae41ea8 100644
> --- a/drivers/gpu/drm/qxl/qxl_drv.c
> +++ b/drivers/gpu/drm/qxl/qxl_drv.c
> @@ -181,6 +181,8 @@ static int qxl_drm_freeze(struct drm_device *dev)
>         struct qxl_device *qdev =3D to_qxl(dev);
>         int ret;
>
> +       cancel_delayed_work_sync(&qdev->fence_ping_work);
> +
>         ret =3D drm_mode_config_helper_suspend(dev);
>         if (ret)
>                 return ret;
> diff --git a/drivers/gpu/drm/qxl/qxl_drv.h b/drivers/gpu/drm/qxl/qxl_drv.=
h
> index cc02b5f10ad9..6ab46018f136 100644
> --- a/drivers/gpu/drm/qxl/qxl_drv.h
> +++ b/drivers/gpu/drm/qxl/qxl_drv.h
> @@ -248,6 +248,9 @@ struct qxl_device {
>
>         struct work_struct gc_work;
>
> +       struct delayed_work fence_ping_work;
> +       struct workqueue_struct *fence_ping_wq;
> +
>         struct drm_property *hotplug_mode_update_property;
>         int monitors_config_width;
>         int monitors_config_height;
> @@ -405,6 +408,7 @@ struct qxl_release *qxl_release_from_id_locked(struct=
 qxl_device *qdev,
>
>  bool qxl_queue_garbage_collect(struct qxl_device *qdev, bool flush);
>  int qxl_garbage_collect(struct qxl_device *qdev);
> +void qxl_release_ping_init(struct qxl_device *qdev);
>
>  /* debugfs */
>
> diff --git a/drivers/gpu/drm/qxl/qxl_kms.c b/drivers/gpu/drm/qxl/qxl_kms.=
c
> index 461b7ab9ad5c..a6431c4b56c9 100644
> --- a/drivers/gpu/drm/qxl/qxl_kms.c
> +++ b/drivers/gpu/drm/qxl/qxl_kms.c
> @@ -260,6 +260,8 @@ int qxl_device_init(struct qxl_device *qdev,
>
>         INIT_WORK(&qdev->gc_work, qxl_gc_work);
>
> +       qxl_release_ping_init(qdev);
> +
>         return 0;
>
>  release_ring_free:
> @@ -289,6 +291,10 @@ void qxl_device_fini(struct qxl_device *qdev)
>         if (!qdev->gc_work.func)
>                 return;
>
> +       cancel_delayed_work_sync(&qdev->fence_ping_work);
> +       if (qdev->fence_ping_wq)
> +               destroy_workqueue(qdev->fence_ping_wq);
> +
>         for (cur_idx =3D 0; cur_idx < 3; cur_idx++) {
>                 if (!qdev->current_release_bo[cur_idx])
>                         continue;
> diff --git a/drivers/gpu/drm/qxl/qxl_release.c b/drivers/gpu/drm/qxl/qxl_=
release.c
> index 06979d0e8a9f..a21f696bf87b 100644
> --- a/drivers/gpu/drm/qxl/qxl_release.c
> +++ b/drivers/gpu/drm/qxl/qxl_release.c
> @@ -21,6 +21,7 @@
>   */
>
>  #include <linux/delay.h>
> +#include <linux/jiffies.h>
>
>  #include <drm/drm_print.h>
>
> @@ -56,6 +57,51 @@ static const char *qxl_get_timeline_name(struct dma_fe=
nce *fence)
>         return "release";
>  }
>
> +/*
> + * The host (QEMU/SPICE) drains the QXL rings only while a display clien=
t
> + * is attached to the VM.  On an unattended VM it stops processing
> + * commands, so releases are never completed and every fence wait
> + * eventually times out with "[TTM] Buffer eviction failed".  Ping the
> + * host periodically while release fences are pending so it keeps draini=
ng
> + * the rings and completing them.
> + */
> +static void qxl_release_ping_queue(struct qxl_device *qdev)
> +{
> +       struct workqueue_struct *wq =3D qdev->fence_ping_wq ?: system_dfl=
_wq;
> +
> +       mod_delayed_work(wq, &qdev->fence_ping_work,
> +                                       msecs_to_jiffies(100));
> +}
> +
> +static void qxl_fence_ping_work(struct work_struct *work)
> +{
> +       struct qxl_device *qdev =3D container_of(to_delayed_work(work),
> +                          struct qxl_device, fence_ping_work);
> +
> +       if (!atomic_read(&qdev->release_count))
> +               return;
> +
> +       /*
> +        * Kick the host so it processes the rings and completes releases=
,
> +        * and queue garbage collection to free them and signal the fence=
s.
> +        *
> +        * The GC work is queued with flush=3Dfalse on purpose: flushing =
here
> +        * could deadlock against the console owner and the worker pool
> +        * (see CVE-2024-36944).  This matches what the interrupt handler
> +        * already does.
> +        */
> +       qxl_io_notify_oom(qdev);
> +       qxl_queue_garbage_collect(qdev, false);
> +
> +       qxl_release_ping_queue(qdev);
> +}
> +
> +void qxl_release_ping_init(struct qxl_device *qdev)
> +{
> +       qdev->fence_ping_wq =3D alloc_ordered_workqueue("qxl-fence-ping",=
 0);
> +       INIT_DELAYED_WORK(&qdev->fence_ping_work, qxl_fence_ping_work);
> +}
> +
>  static long qxl_fence_wait(struct dma_fence *fence, bool intr,
>                            signed long timeout)
>  {
> @@ -65,10 +111,17 @@ static long qxl_fence_wait(struct dma_fence *fence, =
bool intr,
>         qdev =3D container_of(fence->extern_lock, struct qxl_device,
>                             release_lock);
>
> +       /*
> +        * Notify the host before waiting, outside any lock: the conditio=
n
> +        * is evaluated under the release_event waitqueue lock with
> +        * interrupts disabled, and an outb to a wedged host must not hap=
pen
> +        * there.
> +        */
> +       qxl_io_notify_oom(qdev);
> +
>         if (!wait_event_timeout(qdev->release_event,
> -                               (dma_fence_is_signaled(fence) ||
> -                                (qxl_io_notify_oom(qdev), 0)),
> -                               timeout))
> +                                                       dma_fence_is_sign=
aled(fence),
> +                                                       timeout))
>                 return 0;
>
>         cur =3D jiffies;
> @@ -433,6 +486,8 @@ void qxl_release_fence_buffer_objects(struct qxl_rele=
ase *release)
>                        release->id | 0xf0000000, release->base.seqno);
>         trace_dma_fence_emit(&release->base);
>
> +       qxl_release_ping_queue(qdev);
> +
>         list_for_each_entry(entry, &release->bos, list) {
>                 bo =3D entry->bo;
>
> --
> 2.56.1
>
>
