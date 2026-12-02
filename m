Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796213349;
	b=jbvj1+KtQV2K2P4uWPc4YEdYP6SWLVhCQfkMdjF4fIlTrmtSfXTyO4qpBfb5rxcmCiVX
	 ZwZjfo9CHAqIR6cTUS1N0EHCtTe4yovVM2Ry3TGPErNZZiHwK2YC73TwOXd7eBbvFFNLL
	 2PM+rZ1zdy5aRMGYC204QKRpYiHLc9Z9b1fN/tAF2vNqb7zjqvpUSGgWgLJI+c8Qr4uin
	 CeBDczjhZrn0zaJfInp7+FOZx0VIePbiriMKEpJueQZYhpgb9n29lfKKYykf31fd3MCsq
	 iOFb408o84knE3DRY3owA0Z1BvdrpQ2gWj1nRJ7wWd/V6ASOuCyhobv3zrIXspRxgjg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796213349;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:DKIM-Signature:
	 DKIM-Signature:Received:Received:Date:Message-ID:From:To:Cc:Subject:
	 In-Reply-To:References:User-Agent:MIME-Version:Content-Type:
	 X-Spamd-Result:X-Spam-Score:X-Spam-Level:X-Spam-Flag;
	bh=bHLclBBV8bn7oDpPcv7IEygr9tDukLYt2TeXQmkK6g0=;
	b=U4adKa7XTQTiOXfHZzlG070GyUl2C0cS02KMLvUM4YmuQoEqtXWESJ1tyPQv+iytLDCw
	 TcR5kEs5WdG0ail/Y2jfr6QdiMl+fbjzGSPlZkRNTWIs981yvAzf2YQagAnP+lNE+5vkn
	 kej6nRd09QplG171NXVb6zjLLqY1AwhMIbgm0PClo0Ot/6AsbNpkslOOoTmCdvDrIpPVc
	 8glVSTd77+7j7Myj1q4g7Vzn/xcsR2s4qa/WvJrSY73Z3I+YRIE2Cc+CQ/akjKzqBMmXb
	 9IaKwzHxldfnP8L/ek+NDmNm2VU5OXNgm1rgTsUIQEzjXGrRqG53bgMugF/bhELNVtg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.de;
	spf=pass smtp.mailfrom=suse.de;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=1PcintDa;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=jYhAwpM2;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=1PcintDa;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=jYhAwpM2;
	arc=none smtp.remote-ip=195.135.223.131
Received: from smtp-out2.suse.de (smtp-out2.suse.de [195.135.223.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 14CDA606A31A
	for <virtualization@lists.linux.dev>; Wed,  2 Dec 2026 12:09:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 14CDA606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=suse.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=1PcintDa;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=jYhAwpM2;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=1PcintDa;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=jYhAwpM2
Received: from imap1.dmz-prg2.suse.org (unknown [10.150.64.97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out2.suse.de (Postfix) with ESMTPS id 49F821F7A5;
	Wed,  2 Dec 2026 12:09:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1796213347; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=bHLclBBV8bn7oDpPcv7IEygr9tDukLYt2TeXQmkK6g0=;
	b=1PcintDaHqBqHWKSympOCk1VaYkrzn1+4eIJipmu2a/J1oIUaCMbOhtl3ynC2NCLCspQhA
	XbQUoF7EIEEt57r21m2yeVjHbHJ/mEmEFLCoz1j31RE1iAj9/UgpN9yJXYxQSTYBduhKMh
	zfXnKC+yiDSQBUAu4ZrjcP/gLjJKnOo=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1796213347;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=bHLclBBV8bn7oDpPcv7IEygr9tDukLYt2TeXQmkK6g0=;
	b=jYhAwpM2X7U9+eMncmrQLNV97bJFmIUuHylVkqj1T2MFjNuyCNkULBNjIVNN7ekK5ReGc8
	uJc4gT/XbiX/ybCQ==
Authentication-Results: smtp-out2.suse.de;
	none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1796213347; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=bHLclBBV8bn7oDpPcv7IEygr9tDukLYt2TeXQmkK6g0=;
	b=1PcintDaHqBqHWKSympOCk1VaYkrzn1+4eIJipmu2a/J1oIUaCMbOhtl3ynC2NCLCspQhA
	XbQUoF7EIEEt57r21m2yeVjHbHJ/mEmEFLCoz1j31RE1iAj9/UgpN9yJXYxQSTYBduhKMh
	zfXnKC+yiDSQBUAu4ZrjcP/gLjJKnOo=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1796213347;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=bHLclBBV8bn7oDpPcv7IEygr9tDukLYt2TeXQmkK6g0=;
	b=jYhAwpM2X7U9+eMncmrQLNV97bJFmIUuHylVkqj1T2MFjNuyCNkULBNjIVNN7ekK5ReGc8
	uJc4gT/XbiX/ybCQ==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id CE6341348F;
	Wed,  2 Dec 2026 12:09:06 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id q99XK2IKEGt7UQAAD6G6ig
	(envelope-from <tiwai@suse.de>); Wed, 02 Dec 2026 12:09:06 +0000
Date: Wed, 02 Dec 2026 13:09:06 +0100
Message-ID: <87zeunx4t9.wl-tiwai@suse.de>
From: Takashi Iwai <tiwai@suse.de>
To: mynameisjune111@gmail.com
Cc: linux-sound@vger.kernel.org,
	Anton Yakovlev <anton.yakovlev@opensynergy.com>,
	Matias Ezequiel Vara Larsen <mvaralar@redhat.com>,
	tiwai@suse.com,
	perex@perex.cz,
	mst@redhat.com,
	virtualization@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	corbet@lwn.net,
	skhan@linuxfoundation.org,
	rdunlap@infradead.org,
	linux-doc@vger.kernel.org,
	Takashi Iwai <tiwai@suse.de>
Subject: Re: [PATCH v33 05/18] ALSA: pcm: serialize linked buffer actions
In-Reply-To: <20261113-fix-virtio-snd-recovery-final-v33-5-13a934ad5ece@gmail.com>
References: <20261113-fix-virtio-snd-recovery-final-v33-0-13a934ad5ece@gmail.com>
	<20261113-fix-virtio-snd-recovery-final-v33-5-13a934ad5ece@gmail.com>
User-Agent: Wanderlust/2.15.9 (Almost Unreal) Emacs/30.2 Mule/6.0
X-Mailing-List: virtualization@lists.linux.dev
List-Id: <virtualization.lists.linux.dev>
List-Post: <mailto:virtualization@lists.linux.dev>
List-Help: <mailto:virtualization+help@lists.linux.dev>
List-Subscribe: <mailto:virtualization+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:virtualization+unsubscribe@lists.linux.dev>
List-Owner: <mailto:virtualization+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0 (generated by SEMI-EPG 1.14.7 - "Harue")
Content-Type: text/plain; charset=US-ASCII
X-Spamd-Result: default: False [-12.30 / 50.00];
	SUSE_INTERNAL_BYPASS(-9.00)[];
	BAYES_HAM(-3.00)[100.00%];
	MID_CONTAINS_FROM(1.00)[];
	NEURAL_HAM_LONG(-1.00)[-1.000];
	NEURAL_HAM_SHORT(-0.20)[-1.000];
	MIME_GOOD(-0.10)[text/plain];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	FREEMAIL_ENVRCPT(0.00)[gmail.com];
	MIME_TRACE(0.00)[0:+];
	ARC_NA(0.00)[];
	RCPT_COUNT_TWELVE(0.00)[14];
	FREEMAIL_TO(0.00)[gmail.com];
	DKIM_SIGNED(0.00)[suse.de:s=susede2_rsa,suse.de:s=susede2_ed25519];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	FROM_HAS_DN(0.00)[];
	TO_DN_SOME(0.00)[];
	FROM_EQ_ENVFROM(0.00)[];
	RCVD_COUNT_TWO(0.00)[2];
	RCVD_TLS_ALL(0.00)[];
	DBL_BLOCKED_OPENRESOLVER(0.00)[imap1.dmz-prg2.suse.org:helo]
X-Spam-Score: -12.30
X-Spam-Level: 
X-Spam-Flag: NO

On Fri, 13 Nov 2026 10:21:29 +0100,
Joonho Lee via B4 Relay wrote:
> 
> From: Joonho Lee <mynameisjune111@gmail.com>
> 
> Concurrent non-atomic actions on different members of a linked PCM group
> currently lock their own buffer first, then the other members. That
> acquisition order can differ between callers. Sibling buffer mutexes
> also do not close their buffer-access admission counters.
> 
> Close buffer access for every member before taking any buffer mutex, and
> acquire those mutexes in the stable linked-list order while group
> membership is protected. Release every access gate on success and on
> failure, including when a member already has an active buffer access.
> The group action then uses the buffers already held by its caller.
> 
> The PCM stream and group locks are not held across sleeping driver
> prepare callbacks. Single-stream non-atomic actions keep their existing
> buffer-access locking path.
> 
> Fixes: 3c3201f8c7bb ("ALSA: pcm: Fix races among concurrent prepare and hw_params/hw_free calls")
> Fixes: bc55cfd5718c ("ALSA: pcm: Fix potential AB/BA lock with buffer_mutex and mmap_lock")
> Assisted-by: LLM
> Signed-off-by: Joonho Lee <mynameisjune111@gmail.com>

The linked stream actions have been changed recently.
So please revisit.


thanks,

Takashi
