Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796281777;
	b=fUnR1yXVbKi8HhwHBQJlqi/QcVJ0TGEoviWWcPzbtR0LTY3WbPI0uanXnaK4C/O0vfOA
	 ngw61Kr9jvU4GUOeV/sqKEI8GfhTBWsd2T3ADjSgnK0Ws9P/hL7cRapEyBx8jXxw1qSYv
	 tNC0O90ziuv8PRkGJWNfrCRixrGzce9ts0+xwNReh44DePfhBP5PzsEhlGmKEfg+XsQJh
	 yIv8jHqtrXqkVJBz/KJG09EK7ns7fRp28tsfU7DaPwdHWiRSYfAc/2bKiN8WhwN0gGLAd
	 4UpP9rFb1AxuUI78EibyhZXqMO3Ih/6a1hj4sb0wXYeLndJEVpaZLN1o5UrJX1PioUg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796281777;
	h=DMARC-Filter:DKIM-Signature:X-MC-Rep:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:In-Reply-To:X-Mimecast-Spam-Score:X-Mimecast-MFC-PROC-ID:
	 X-Mimecast-Originator:Content-Type:Content-Disposition;
	bh=ETzGdDizTvzfXblD9XT0h92GlxtS52hMloknGgf2l5Q=;
	b=zSPwqt1u6EkxbikwrlY3+ZJjyXw2XduU8KmbkrjL910jq7HzBllGh6v0fkAfEVOLey3T
	 bBTEPqcAvGFtDoG7tyFcE4WGAtvMhZT1n4KkhqxGQd2nXW03CWQMhdqdCIcNkr3BIIkXj
	 xpNPtp76Rt0IPr+MeuZIfwEm+VAjb46M2f7YO3iaWWtGHUf9hiGduENK4a/YvibD+QLk3
	 r4fELqtQmjP3fv2H3Eji5GJzaOZaDIGzIc+XfL5vE37IFXIGGN0Z143tmmJRwK0yE/C/c
	 MzsFXV2jPmhH3eU5iEhhGZzkHZe84j56P7brOzz+kn6UptQRIblYONuOPe/3YqvoDfw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=TnCaPbKc;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7E78A606A338
	for <virtualization@lists.linux.dev>; Thu,  3 Dec 2026 07:09:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7E78A606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=TnCaPbKc
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796281775;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=ETzGdDizTvzfXblD9XT0h92GlxtS52hMloknGgf2l5Q=;
	b=TnCaPbKcR5MlZIlWLV54EKQ/A6mWpzyEvWkE6uiEJAsGN2vA5HIOLo0AHMn7t6xSOs1lVz
	hcxRIQp2jqbYXOavK/vfFHbBQ8Xlr2O8wsDXyqWBKFh0p/f73GEI6BXRm1PwGdE7UxAmEY
	DzoSPbgLOP7CZxVIGpJXQ2/5KfZYjrg=
X-MC-Rep: binary re single
Received: from mail-wm1-f70.google.com (mail-wm1-f70.google.com
 [209.85.128.70]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-607-QiKr0UJ8PRuBMcMRQKcPxA-1; Thu, 3 Dec 2026 07:09:33 +0000
X-MC-Unique: QiKr0UJ8PRuBMcMRQKcPxA-1
X-Mimecast-MFC-AGG-ID: QiKr0UJ8PRuBMcMRQKcPxA_1796281772
Received: by mail-wm1-f70.google.com with SMTP id 5b1f17b1804b1-4bba5f21b85so3174585e9.1
        for <virtualization@lists.linux.dev>; Wed, 02 Dec 2026 23:09:33 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796281772; x=1796886572;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ETzGdDizTvzfXblD9XT0h92GlxtS52hMloknGgf2l5Q=;
        b=NBXdZHeI02nDODLZyPQe8IMScHxfiflzN1zOR83V7zNhtTnVU4FCjVM2Wv38Pnsfwd
         UookeukgvOKnw0xy5QTb1L5rl6w6KD+j7z4b/Gt0DAUGpW0fttZoLMc8Dyn8SjffToqU
         aoe7s0katRAXTIyHBR9nxQ3c3LCdg/LPmB3jC3pUrXbyjoQX1rSoIScnWOuYIa7J6QEk
         IFsWx1A1x6JPYpe+UmJYZY0/mTjdorVOaDkn13TFoz14Z4JCOlmuhGKuCFOXyum2rpAU
         +Hp73iErKnr4IBLi3DUuhkmW/kZCAQyQUykgIjChP8n1NffKZ0Rn5sQTzmEj3LAJc9Z3
         GzXQ==
X-Forwarded-Encrypted: i=1; AL+hErE7XcwpkvC2KgLGrA2QaaWZQn+DZby1+z/fbVr2KT05LcHJCTqk36e3GWdvUUR7+6o2f5emkhFgdr9qUcN+Qg==@lists.linux.dev
X-Gm-Message-State: APuU4Z9tXp/NBVb6GE+zE9EpCJVvDF+1RUgEJXH+9ZNbBPvUU1ApQH1y
	poV39eOSwmNRXlntr+bqT3IHRGAVAGPjC5cV783ey+9E624XI5m6fpSi9MYi0LCDU5jRCU2QjDm
	NfCGXh3L2HkGy/VxjkgSsytTsCmXuEKCTwJnMTfkNGBmPAKMHvy58pIFAV/dUty7Hdt4H
X-Gm-Gg: AZFdTZfBhEvuUSE96fUrWwI1tqELpFLEPe+pnLlVKXKzj8jJIXEYOxaJrPMWs2Bv2ct
	wjGUoCaBE/VIzop2zguBpxPe10y9BvVAhGX8u2/rGWIWDXTGt1VtFp/o1VPhzxUdpz8LqDjDJve
	4qt89LenFoP0ihjP3g1qX2Nk2R5NArEuBtlKgef793nBwr0wUwgYKZa3DtNbTKRLmf+Ihksbmt+
	973SfuDvY1oH9tK9EmyLk47cc9RhlKqU78j+7UxtWNW1ZAPqR+6XjGyQdB6ZvI2pQoRgO0QIaPs
	S37kV/21GA+8tSsHDLAKZ8lmHDWjJXCKZLaRdV+aPZOoIcb1YTk1h05z1zjTU1Nq2sFDYqsU/q9
	Rd3Y9cMKc8qebWocIhS/rEr/hL0x3fZVylcxOlJB1rw==
X-Received: by 2002:a7b:cd14:0:b0:4a2:10d:5e0d with SMTP id 5b1f17b1804b1-4bbe19f3dbamr15079185e9.14.1796281772257;
        Wed, 02 Dec 2026 23:09:32 -0800 (PST)
X-Received: by 2002:a7b:cd14:0:b0:4a2:10d:5e0d with SMTP id 5b1f17b1804b1-4bbe19f3dbamr15078545e9.14.1796281771567;
        Wed, 02 Dec 2026 23:09:31 -0800 (PST)
Received: from redhat.com ([2a0d:6fc0:153a:4c00:6468:7acf:febf:a046])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ca120cbee5sm13697571f8f.32.2026.12.02.23.09.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 23:09:30 -0800 (PST)
Date: Thu, 3 Dec 2026 02:09:28 -0500
From: "Michael S. Tsirkin" <mst@redhat.com>
To: Prabhakar Reddy K <k.prabhakarr84@gmail.com>
Cc: Jason Wang <jasowang@gmail.com>,
	Eugenio =?iso-8859-1?Q?P=E9rez?= <eperezma@redhat.com>,
	kvm@vger.kernel.org, virtualization@lists.linux.dev,
	netdev@vger.kernel.org, linux-kernel@vger.kernel.org,
	syzbot+f59eab881ec20d423ab0@syzkaller.appspotmail.com
Subject: Re: [PATCH] vhost_task: avoid hanging in vhost_task_stop() when
 worker is frozen
Message-ID: <20261203020714-mutt-send-email-mst@kernel.org>
References: <20261202062516.677164-1-K.Prabhakarr84@gmail.com>
X-Mailing-List: virtualization@lists.linux.dev
List-Id: <virtualization.lists.linux.dev>
List-Post: <mailto:virtualization@lists.linux.dev>
List-Help: <mailto:virtualization+help@lists.linux.dev>
List-Subscribe: <mailto:virtualization+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:virtualization+unsubscribe@lists.linux.dev>
List-Owner: <mailto:virtualization+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
In-Reply-To: <20261202062516.677164-1-K.Prabhakarr84@gmail.com>
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: PqAMm_aI9fJ8vpULwtzeuMsvPqIvP8z2IKebEpjIFpA_1796281772
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

On Wed, Dec 02, 2026 at 11:55:16AM +0530, Prabhakar Reddy K wrote:
> vhost_task_stop() currently waits for the worker thread to exit by calling
> wait_for_completion(&vtsk->exited). But, vhost_task workers run as
> PF_USER_WORKER threads and call get_signal() when a signal or freeze
> request is pending.
> 
> This causes an indefinite hang in the following scenario:
> 1. A process holding a vhost_task worker (for example, KVM's
>    kvm-nx-lpage-recovery thread) is frozen via cgroup v1 (__refrigerator),
>    cgroup v2 (do_freezer_trap), or stopped via SIGSTOP (do_signal_stop).
> 2. Another unfrozen process closes the last reference to the VM/device and
>    calls vhost_task_stop().
> 3. vhost_task_stop() sets VHOST_TASK_FLAGS_STOP and wakes the worker, but
>    get_signal() immediately loops back into the freeze/stop trap without
>    returning to vhost_task_fn().
> 4. complete(&vtsk->exited) is never reached, so vhost_task_stop() blocks
>    forever in D state.
> 
> Instead of waiting for a frozen or stopped worker to exit, split the
> two tasks that wait_for_completion() previously did:
> 
> - Lifetime of struct vhost_task: Replace struct completion with a
>   refcount_t initialized to 2 (one reference for the worker, one for the
>   caller). Whichever side finishes last releases vtsk->task and frees vtsk.
> - Lifetime of vtsk->data: Extend exit_mutex to also serialize vtsk->fn().
>   In vhost_task_stop(), set VHOST_TASK_FLAGS_STOP and wake the worker
>   first (so callbacks sleeping in schedule_timeout() wake up immediately),
>   then briefly lock and unlock exit_mutex. This waits for any in-flight
>   vtsk->fn() or handle_sigkill() to finish without blocking on a worker
>   trapped in get_signal().
> 
> When the cgroup is later thawed or the process receives SIGCONT/SIGKILL,
> the worker leaves get_signal(), sees VHOST_TASK_FLAGS_STOP, skips
> vtsk->fn() and handle_sigkill(), drops its reference, and exits cleanly.
> 
> Reported-by: syzbot+f59eab881ec20d423ab0@syzkaller.appspotmail.com
> Closes: https://syzkaller.appspot.com/bug?extid=f59eab881ec20d423ab0
> Fixes: f9010dbdce91 ("fork, vhost: Use CLONE_THREAD to fix freezer/ps regression")
> Signed-off-by: Prabhakar Reddy K <K.Prabhakarr84@gmail.com>

Sorry I'm not inclined to add extra locking nd refcounting all over the
place for the sole benefit of the slowest of the slow paths of freeze.
Pls find a way to do it without so much overhead.


> ---
> Tested with the syzbot cgroup v1 reproducer, custom cgroup v2 and SIGSTOP
> reproducers, and a 100-iteration race loop under KASAN and Lockdep with no
> warnings or leaked worker threads.
> 
> This is one of my first kernel patches, so any feedback on the approach
> (especially regarding exit_mutex in vhost_task_fn's loop) is very welcome
> 
>  kernel/vhost_task.c | 40 +++++++++++++++++++++++++---------------
>  1 file changed, 25 insertions(+), 15 deletions(-)
> 
> diff --git a/kernel/vhost_task.c b/kernel/vhost_task.c
> index 3717885a5..56b908046 100644
> --- a/kernel/vhost_task.c
> +++ b/kernel/vhost_task.c
> @@ -3,7 +3,7 @@
>   * Copyright (C) 2021 Oracle Corporation
>   */
>  #include <linux/slab.h>
> -#include <linux/completion.h>
> +#include <linux/refcount.h>
>  #include <linux/sched/task.h>
>  #include <linux/sched/vhost_task.h>
>  #include <linux/sched/signal.h>
> @@ -17,13 +17,21 @@ struct vhost_task {
>  	bool (*fn)(void *data);
>  	void (*handle_sigkill)(void *data);
>  	void *data;
> -	struct completion exited;
> +	refcount_t refcnt;
>  	unsigned long flags;
>  	struct task_struct *task;
> -	/* serialize SIGKILL and vhost_task_stop calls */
> +	/* serialize fn, SIGKILL, and vhost_task_stop calls */
>  	struct mutex exit_mutex;
>  };
>  
> +static void vhost_task_put(struct vhost_task *vtsk)
> +{
> +	if (refcount_dec_and_test(&vtsk->refcnt)) {
> +		put_task_struct(vtsk->task);
> +		kfree(vtsk);
> +	}
> +}
> +
>  static int vhost_task_fn(void *data)
>  {
>  	struct vhost_task *vtsk = data;
> @@ -38,15 +46,19 @@ static int vhost_task_fn(void *data)
>  				break;
>  		}
>  
> +		mutex_lock(&vtsk->exit_mutex);
>  		/* mb paired w/ vhost_task_stop */
>  		set_current_state(TASK_INTERRUPTIBLE);
>  
>  		if (test_bit(VHOST_TASK_FLAGS_STOP, &vtsk->flags)) {
>  			__set_current_state(TASK_RUNNING);
> +			mutex_unlock(&vtsk->exit_mutex);
>  			break;
>  		}
>  
>  		did_work = vtsk->fn(vtsk->data);
> +		mutex_unlock(&vtsk->exit_mutex);
> +
>  		if (!did_work)
>  			schedule();
>  	}
> @@ -62,8 +74,8 @@ static int vhost_task_fn(void *data)
>  		vtsk->handle_sigkill(vtsk->data);
>  	}
>  	mutex_unlock(&vtsk->exit_mutex);
> -	complete(&vtsk->exited);
>  
> +	vhost_task_put(vtsk);
>  	do_exit(0);
>  }
>  
> @@ -88,20 +100,18 @@ EXPORT_SYMBOL_GPL(vhost_task_wake);
>   */
>  void vhost_task_stop(struct vhost_task *vtsk)
>  {
> -	mutex_lock(&vtsk->exit_mutex);
> -	if (!test_bit(VHOST_TASK_FLAGS_KILLED, &vtsk->flags)) {
> -		set_bit(VHOST_TASK_FLAGS_STOP, &vtsk->flags);
> +	set_bit(VHOST_TASK_FLAGS_STOP, &vtsk->flags);
> +	if (!test_bit(VHOST_TASK_FLAGS_KILLED, &vtsk->flags))
>  		vhost_task_wake(vtsk);
> -	}
> -	mutex_unlock(&vtsk->exit_mutex);
>  
>  	/*
> -	 * Make sure vhost_task_fn is no longer accessing the vhost_task before
> -	 * freeing it below.
> +	 * Wait for any in-flight vtsk->fn() or handle_sigkill() to finish
> +	 * before returning so callers can safely free vtsk->data.
>  	 */
> -	wait_for_completion(&vtsk->exited);
> -	put_task_struct(vtsk->task);
> -	kfree(vtsk);
> +	mutex_lock(&vtsk->exit_mutex);
> +	mutex_unlock(&vtsk->exit_mutex);
> +
> +	vhost_task_put(vtsk);
>  }
>  EXPORT_SYMBOL_GPL(vhost_task_stop);
>  
> @@ -134,7 +144,7 @@ struct vhost_task *vhost_task_create(bool (*fn)(void *),
>  	vtsk = kzalloc_obj(*vtsk);
>  	if (!vtsk)
>  		return ERR_PTR(-ENOMEM);
> -	init_completion(&vtsk->exited);
> +	refcount_set(&vtsk->refcnt, 2);
>  	mutex_init(&vtsk->exit_mutex);
>  	vtsk->data = arg;
>  	vtsk->fn = fn;
> -- 
> 2.56.1
> 
