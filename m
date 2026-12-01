Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796129523;
	b=k4/llQ7Z9rMhuUDGcmBJJs94kOzIgPOm+sFQyJtC75zZvZtXHPzEbG8MLCTrhqB/zT7Z
	 ++CXwZbyRJcudoUzG09FYgjcG9ukJkxmVs+C506lxtsn6drRRMDcMVMSou7/YmUtwEWyq
	 5fekfbXzMtsS/V6zw2zIAq0n4u9cHwzUj2mObvjFxzmwuITnR0jYG6JpxZiMmdVUpKUXf
	 gjv1JeE/YlwZqgJcdWZSO019VMyczB7B3KlGe8TFlPfjRw1qBkOhUXXfPnoZzNS1cj7dR
	 BrDBcvEa8Jfx4TXi2M5Y0gjed8sxJP6ylgurvqXWAUkbnrXorg12EJi4IkaLWwJXd6g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796129523;
	h=DMARC-Filter:DKIM-Signature:X-MC-Rep:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:In-Reply-To:X-Scanned-By:
	 X-Mimecast-MFC-PROC-ID:X-Mimecast-Originator:Content-Type:
	 Content-Disposition;
	bh=vQor1PQhA37TZI4Q0D7JZBhP1eATeAIyKYG/6jgpGRc=;
	b=XxCsxXOy/7Gv9lp0rjJXJcoNjf10eWVS1EdtqHvZBnumP80ZoDNXC8xtt3w02TMzeDnR
	 45HKOz9mnxP+lMO0wJsmoQ5v5KAWvNn7BAfKy3ITMyCwpvHlfk8J6B3n76WCYJqVBh/Um
	 8jwfmOjzMq1aySCnVUA2WIvHUzf5L+tvlHJ/2nayTXkJ1KLFjgMOf2bdhnZL/7wFqIUQu
	 A7jSH+JIHRvffBOKoGfS03t/pstaXD/YhScCHWJUZMzK07UKveVtWqJ0D6jrJVjE/zzdO
	 juQN2MrZpFjh2sVWmPBKT4/wfZ09uyD6mFJezUVu0XkmSwDhzC5b+kkmNF2SVKLe6iA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=YUm7VL6W;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3CC7F606A33C
	for <virtualization@lists.linux.dev>; Tue,  1 Dec 2026 12:52:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3CC7F606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=YUm7VL6W
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796129522;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=vQor1PQhA37TZI4Q0D7JZBhP1eATeAIyKYG/6jgpGRc=;
	b=YUm7VL6W3fyS3TiE2q9IMVIpYwYimJ5lFfitQ4p5bGzBYZ+N67ZkS2eK322dCuKbnHIX3K
	PZ4iuafxcnmLxL+6ChdyPhqq37PW9tqXLWzpYke30otq78V8pTPkJOVRT5StCR2691UbNi
	uc3fqFYkxKQpHsl7fw4ZlQulpASClPA=
X-MC-Rep: binary re single
Received: from mx-prod-mc-03.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-272-bSafmIiPMj-q-UuNGLfwbw-1; Tue,
 1 Dec 2026 12:51:57 +0000
X-MC-Unique: bSafmIiPMj-q-UuNGLfwbw-1
X-Mimecast-MFC-AGG-ID: bSafmIiPMj-q-UuNGLfwbw_1796129515
Received: from mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.17])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-03.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id DB6941953941;
	Tue,  1 Dec 2026 12:51:54 +0000 (UTC)
Received: from localhost (headnet04.pony-001.prod.iad2.dc.redhat.com [10.2.32.116])
	by mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP id DFBBB1955F75;
	Tue,  1 Dec 2026 12:51:53 +0000 (UTC)
Date: Tue, 1 Dec 2026 07:51:52 -0500
From: Stefan Hajnoczi <stefanha@redhat.com>
To: Bobby Eshleman <bobbyeshleman@meta.com>
Cc: Stefano Garzarella <sgarzare@redhat.com>,
	"Michael S. Tsirkin" <mst@redhat.com>,
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	Eric Dumazet <edumazet@kernel.org>,
	"David S. Miller" <davem@davemloft.net>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>, virtualization@lists.linux.dev,
	netdev@vger.kernel.org, kvm@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH net-next] MAINTAINERS: add Bobby Eshleman as vsock
 co-maintainer
Message-ID: <20261201125152.GA1044438@shajnocz.csb>
References: <20261130-maintainers-v1-1-5ad9e83d2d34@meta.com>
X-Mailing-List: virtualization@lists.linux.dev
List-Id: <virtualization.lists.linux.dev>
List-Post: <mailto:virtualization@lists.linux.dev>
List-Help: <mailto:virtualization+help@lists.linux.dev>
List-Subscribe: <mailto:virtualization+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:virtualization+unsubscribe@lists.linux.dev>
List-Owner: <mailto:virtualization+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
In-Reply-To: <20261130-maintainers-v1-1-5ad9e83d2d34@meta.com>
X-Scanned-By: MIMEDefang 3.0 on 10.30.177.17
X-Mimecast-MFC-PROC-ID: 93fBAlexIHbAfq3Cjx2AIU3byubUN90bD9R5pCtb3sU_1796129515
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

On Mon, Nov 30, 2026 at 05:22:30PM -0800, Bobby Eshleman wrote:
> Add myself as a co-maintainer of VM SOCKETS (AF_VSOCK) and VIRTIO AND
> VHOST VSOCK DRIVER to further help with patch review and ongoing
> maintenance.
> 
> For context, discussed offlist with Stefano and Stefan beforehand.
> 
> Signed-off-by: Bobby Eshleman <bobbyeshleman@meta.com>
> ---
>  MAINTAINERS | 4 ++--
>  1 file changed, 2 insertions(+), 2 deletions(-)

Thanks for stepping up!

Reviewed-by: Stefan Hajnoczi <stefanha@redhat.com>

