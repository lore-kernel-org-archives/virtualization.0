Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798220864;
	b=TK4ufxeRkb+lSIFpe/kXGKtrO/cUD00pNzYJCkqX6/5JEmbosjDb47+oXnfrAI9L34Yx
	 WezBKjEjbvzY/fWwLevlKs7nqxrLeBvTSP/0+A3akn5HfReGL+cHg6B7fseltyg3rYq+u
	 OlRCHSzgiKMSVzsuHQTfC01+EQvMI5TB8KTOFe50VHsPy42J45ncGwD/WNUVjU+Q4on9f
	 /PN1cCk90+EAKCes+rwNZDd5IHr7+U8k4klzH49dTGIkOUT6epwdXr2983oy5UDzpX5Vr
	 5ClK0Z9zIpE+XjM2QL6+wCfr20NOHLJEYfjQ3sMvNQHnxhBPPdjcprUXndkl6BxfVdw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798220864;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:In-Reply-To:X-Mimecast-Spam-Score:X-Mimecast-MFC-PROC-ID:
	 X-Mimecast-Originator:Content-Type:Content-Disposition;
	bh=UFoZlu2WK1tB+dAmzEGneaDgeZXSLjd+jvUNJB2A1mQ=;
	b=mUwUzr07TosVSCQ1tRLA7O4DYMOdMb9Z1pPYi3SIlKY2/S3vXya+HvOnhk/SK1wNnL9A
	 /GdMM8Wg5Z8NdWrmIFmEOnx1YDvEJ4001p57eGNpoC0qA3AdWCU1mFOKUcwOx5Q+aE2Nk
	 xYZWRexluOPk9EHzI6ToVNBOy4aDHIVccK5OlgjEAqDttEDL6jS1B2ERfZIETYtBe+ke5
	 Ux7JbuAZzXghBr//5BVkTotH9CUXAw8kNIVggGUAzU6ha51I3pfr2BgzV36Hcppx2ktBj
	 qzy8ZqUyHUXytljuAZICpURd9TbU++QIkGMl5pd3BCPSMEOnA/YhZS2PdDgY7Wv1U0A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=TWCkvm5u;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 144FF606A334
	for <virtualization@lists.linux.dev>; Fri, 25 Dec 2026 17:47:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 144FF606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=TWCkvm5u
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1798220863;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=UFoZlu2WK1tB+dAmzEGneaDgeZXSLjd+jvUNJB2A1mQ=;
	b=TWCkvm5u80Fw3A7DlU1n3tLfhV6oCl0DeHZBo0XsjgTRayLaBPQ5mVGIN8awIz3eFBX5cw
	Omg0QhRXl8Iasg+RerCZgvp7EojEP4hj0TsPoXl/UimiReFA24flqKlkXmMRgQqze/FeJo
	p+X59A3jpruEFZVnwyw1VGeZn9t52Xk=
Received: from mail-wm1-f72.google.com (mail-wm1-f72.google.com
 [209.85.128.72]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-517-5kGknCnoNCmA-jWpwKftPA-1; Fri, 25 Dec 2026 17:47:41 +0000
X-MC-Unique: 5kGknCnoNCmA-jWpwKftPA-1
X-Mimecast-MFC-AGG-ID: 5kGknCnoNCmA-jWpwKftPA_1798220860
Received: by mail-wm1-f72.google.com with SMTP id 5b1f17b1804b1-4bd857721e3so21706315e9.2
        for <virtualization@lists.linux.dev>; Fri, 25 Dec 2026 09:47:40 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798220860; x=1798825660;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=UFoZlu2WK1tB+dAmzEGneaDgeZXSLjd+jvUNJB2A1mQ=;
        b=YsMscJHJpZtVYYbijPqBaYxlFGZNTDu7hwm8YUzQlH30tjQmnKIQ/d0U1FQ+P7K4+i
         +0tbPDOGAGVdeCs9KIj3OAvX0aZ6rZd6rtzyeyNPWEf+aPJDlkDHC3kPcZUIq/QPcVOv
         blM0ft1o+GxXXrBsH3/x0IXMVLDkdMIKj+Fz2xGVC8/bfTGFEDJFceIfQV5HTX7TUX/j
         EWnyXnscEvHq05c8BFGBvl7PG2vWWB4zqjHBK4bLWP+TwLuZ4NAVdYyspIlclgpBvzd6
         rZ1ScapSX17xkb/Uz4ETV5FB3BGDtQtKQLkZe0ahel/VU/cAP+yRalZT7CnRuOPh1C7C
         7YvQ==
X-Forwarded-Encrypted: i=1; AL+hErGti0azZ9g7GZlhvedaj4FdzxdcqY1febje/gaI6ESDO3crztfJ9mEfYGRMpaQZZRRlBRYkZK+G5AQ5rJ8Chw==@lists.linux.dev
X-Gm-Message-State: AB4q+uEvInQgx44xaD0nDw8Ab/0d8vmy5WX8bZbBzGa1ec/5qOCAKQM0
	/59J0tx3bxRAl9qgmcZlQoNQcIO5k9w/SWZ8HsCEIhJFO2G4GZBmnPu2HZpVRcgpO1tllzafMmi
	BiD6dxaAgOwkbSfELjoz8JfmkRzm5YjA3M2xjskRNWml3bhYwR3SDb2JTv6la2CLyyz/0
X-Gm-Gg: AZFdTZfba3q1vryzi71f9Ddg+3Y4p9XJYZqodtX5k0J9WUsRMAHPYZGeilFIxVMfnF/
	Db/f/7mdyqHvzkYvPkGfNBs5z1IjCYN61E7u5XEckTKWTw8I9ihmuGhUxwNboZDEXAEwhNEArqW
	CsZ67bsp+NuRsyECXjwCCtLhAiEx7k4ETT/KHHcRJCnhxWB3cDGYwKVuBuEUgU8fWVdnv9F3U5Y
	9ZcAk49w5geO7wuVfE/VriiBAzucl91Qh4xYUEdXn/NlKInu2+kg8FU6jkkSxv3Lag1PLufCQox
	Rt/1FwAa9j3go1Kmjw4+U5fxfuYGUB0tUW8g0+RGiLPd4BfGqzAF0DpK8mGgTN1UAv8BB44alBl
	2OzfXiKME9EdWQbMaczEH0mqfx1PWKbPsPymE0blLZm0DZ2dfpYVK
X-Received: by 2002:a05:600c:c83:b0:4bd:b4af:d1ff with SMTP id 5b1f17b1804b1-4bdcf80d0d7mr210802335e9.0.1798220859720;
        Fri, 25 Dec 2026 09:47:39 -0800 (PST)
X-Received: by 2002:a05:600c:c83:b0:4bd:b4af:d1ff with SMTP id 5b1f17b1804b1-4bdcf80d0d7mr210802065e9.0.1798220859136;
        Fri, 25 Dec 2026 09:47:39 -0800 (PST)
Received: from redhat.com ([2a06:c701:73c6:e00:1dd0:965:e0bb:2f43])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb1056a43sm483104985e9.14.2026.12.25.09.47.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 09:47:38 -0800 (PST)
Date: Fri, 25 Dec 2026 12:47:34 -0500
From: "Michael S. Tsirkin" <mst@redhat.com>
To: Andrew Stellman <bugs@stellman-greene.com>
Cc: Jason Wang <jasowangio@gmail.com>,
	Eugenio =?iso-8859-1?Q?P=E9rez?= <eperezma@redhat.com>,
	Stjepan Poljak <stjepan.poljak@gmail.com>, kvm@vger.kernel.org,
	virtualization@lists.linux.dev, netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2] vhost: reject NEXT on indirect descriptors
Message-ID: <20261225124441-mutt-send-email-mst@kernel.org>
References: <20261225170133.6282-1-bugs@stellman-greene.com>
X-Mailing-List: virtualization@lists.linux.dev
List-Id: <virtualization.lists.linux.dev>
List-Post: <mailto:virtualization@lists.linux.dev>
List-Help: <mailto:virtualization+help@lists.linux.dev>
List-Subscribe: <mailto:virtualization+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:virtualization+unsubscribe@lists.linux.dev>
List-Owner: <mailto:virtualization+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
In-Reply-To: <20261225170133.6282-1-bugs@stellman-greene.com>
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: TP75Y3XNTbSWS5inVDByeTG3i_0qmRnAJr6aPzGXm-A_1798220860
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

On Fri, Dec 25, 2026 at 12:01:33PM -0500, Andrew Stellman wrote:
> From: Andrew Stellman <astellman@stellman-greene.com>
> 
> vhost_get_vq_desc_n() follows NEXT on an indirect descriptor, so a guest
> can chain up to vq->num indirect tables with a large len, and
> get_indirect() translates each whole table.


and then what?

>  Fail the chain if a
> descriptor has both INDIRECT and NEXT.  vhost used to accept such chains.

so what?

> The issue

what is the issue?

> was found by Claude Opus 5.5 and Claude Sonnet 5.5 running
> Quality Playbook, an LLM-driven code review tool:
> https://github.com/andrewstellman/quality-playbook
> The fix was drafted with OpenAI GPT-6 (Codex), and this changelog with
> OpenAI GPT-6 (Codex) and Claude Sonnet 5.6; I reviewed both of them.


given you reviewed it presumably you know what is the issue? pls describe it.

> Fixes: 3a4d5c94e959 ("vhost_net: a kernel-level virtio server")
> Suggested-by: Stjepan Poljak <stjepan.poljak@gmail.com>
> Signed-off-by: Andrew Stellman <astellman@stellman-greene.com>
> ---
> v2: reject INDIRECT|NEXT, as Stjepan Poljak and the Sashiko review
> suggested, since v1's entry count could be bypassed.
> 
> Tested on mainline a3e4404bbb72 (arm64 QEMU, KASAN, preempt=none): a
> 32768-descriptor INDIRECT|NEXT chain completed before and failed after.

why is that a gain?

> A reproducer is available on request.

reproducer of what?

> v1: https://lore.kernel.org/r/20261211142516.94046-1-bugs@stellman-greene.com
> 
>  drivers/vhost/vhost.c | 4 ++++
>  1 file changed, 4 insertions(+)
> 
> diff --git a/drivers/vhost/vhost.c b/drivers/vhost/vhost.c
> index a00151932e4e..bf2f0e8e155f 100644
> --- a/drivers/vhost/vhost.c
> +++ b/drivers/vhost/vhost.c
> @@ -3012,6 +3012,10 @@ int vhost_get_vq_desc_n(struct vhost_virtqueue *vq,
>  			return -EFAULT;
>  		}
>  		if (desc.flags & cpu_to_vhost16(vq, VRING_DESC_F_INDIRECT)) {
> +			if (unlikely(desc.flags & cpu_to_vhost16(vq, VRING_DESC_F_NEXT))) {
> +				vq_err(vq, "Indirect descriptor has NEXT flag: idx %d\n", i);
> +				return -EINVAL;
> +			}
>  			ret = get_indirect(vq, iov, iov_size,
>  					   out_num, in_num,
>  					   log, log_num, &desc);
> -- 
> 2.53.0
> 
